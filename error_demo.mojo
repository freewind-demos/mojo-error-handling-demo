# Mojo 错误处理示例
# 展示 Mojo 的错误处理机制

# 定义可能失败的操作
fn divide(a: Int, b: Int) raises -> Int:
    if b == 0:
        raise Error("除数不能为零")
    return a // b

# 使用 try-catch 处理错误
fn main():
    try:
        let result = divide(10, 2)
        print("10 / 2 =", result)

        # 这个会抛出异常
        let result2 = divide(10, 0)
        print("这行不会执行")
    except e:
        print("捕获到错误:", e)

    print("程序继续执行")
