From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm-ce: native image can not handle non ASCII file names in NixOS
Date: Sat, 06 Dec 2025 01:04:26 +0000
Message-ID: <279616.c3619100632@nixpkgs.nixlore.dev>
In-Reply-To: <279616@nixpkgs.nixlore.dev>
References: <279616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279616#issuecomment-3619100632
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed
```
❯ java --version
openjdk 25 2025-09-16
OpenJDK Runtime Environment GraalVM CE 25+37.1 (build 25+37-jvmci-b01)
OpenJDK 64-Bit Server VM GraalVM CE 25+37.1 (build 25+37-jvmci-b01, mixed mode, sharing)
```
https://github.com/user-attachments/assets/3e7e0370-f04f-4591-a0b4-1a2269627296
```
❯ ./test
我可以吞下玻璃而不伤害身体
~/tmp/zhcn via ☕ v25
❯ ./test
/tmp/xyz/我可以吞下玻璃而不伤害身体.txt
/tmp/xyz/正規表現は非常に役に立つツールテキストを操作することです.txt
/tmp/xyz/정규 표현식은 매우 유용한 도구 텍스트를 조작하는 것입니다.txt
/tmp/xyz/正規表現は非常に役.txt
/tmp/xyz/中文.txt
我可以吞下玻璃而不伤害身体
```
