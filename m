From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: httping
Date: Mon, 06 Jan 2025 16:52:00 +0000
Message-ID: <371491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371491
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`httping` fails to build on master:

```
/build/source/main.c: In function 'main':
/build/source/main.c:1066:9: error: implicit declaration of function 'bindtextdomain' [-Wimplicit-function-declaration]
 1066 |         bindtextdomain("httping", LOCALEDIR);
      |         ^~~~~~~~~~~~~~
/build/source/main.c:1067:9: error: implicit declaration of function 'textdomain'; did you mean 'nextdown'? [-Wimplicit-function-declaration]
 1067 |         textdomain("httping");
      |         ^~~~~~~~~~
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371491
