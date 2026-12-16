// An empty declaration in an interface body — a stray `;`, e.g. left over
// after a property definition — parses as an `EmptyDecl` member of the
// interface. An empty declaration is not an interface requirement, so a
// conforming type must not be diagnosed with
// "missing interface member ''".

//TEST:SIMPLE:
//TEST:INTERPRET(filecheck=CHECK):

interface IFoo
{
    property int X { get; };
}

struct Foo : IFoo
{
    property int X { get { return 3; } }
}

// A bare `;` member is the same case.
interface IEmpty
{
    ;
}

struct Empty : IEmpty
{
}

int getX<T : IFoo>(T t)
{
    return t.X;
}

void main()
{
    Foo f;
    // CHECK: result: 3
    printf("result: %d\n", getX(f));
}
