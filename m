From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 04.03.07 -> 05.00.01
Date: Sun, 09 Jun 2024 12:24:11 +0000
Message-ID: <318479.c2156511738@nixpkgs.nixlore.dev>
In-Reply-To: <318479@nixpkgs.nixlore.dev>
References: <318479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318479#issuecomment-2156511738
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318479` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- remind
```
       > funcs.c:3255:13: error: static declaration of 'unsetenv' follows non-static declaration
       > static void unsetenv(char const *varname)
       >             ^
       > /nix/store/21rgqylgwrms6xzqdf9ggs1wdljh1sqx-libSystem-11.0.0/include/stdlib.h:252:6: note: previous declaration is here
       > int      unsetenv(const char *) __DARWIN_ALIAS(unsetenv);
       >          ^
       > 2 errors generated.
```
