# Mojo 错误处理

## 简介

展示 Mojo 的错误处理机制，使用 `raises` 关键字声明可能抛出异常的函数。

## 启动

```bash
mojo run error_demo.mojo
```

## 教程

### 抛出异常

```mojo
fn divide(a: Int, b: Int) raises -> Int:
    if b == 0:
        raise Error("除数不能为零")
    return a // b
```

### 捕获异常

```mojo
try:
    let result = divide(10, 0)
except e:
    print("捕获到错误:", e)
```
