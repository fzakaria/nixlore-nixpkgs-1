From: "gustavomedeiross" <gustavomedeiross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Mon, 18 Nov 2024 23:25:19 +0000
Message-ID: <355486.c2484375893@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2484375893
X-GitHub-Login: gustavomedeiross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this issue really fixed? After updating my flake.lock (rev `5e4fbfb6b3de1aa2872b76d49fafc942626e2add`) I still see `error: tool 'git' not found`, but this time without the warnings, e.g. `warning: unhandled Target key DefaultVariant [...]`. 

Now the output looks like this:

```
$ git st
error: tool 'git' not found

$ xcrun --find git
error: tool 'git' not found

$ xcrun --find clang
/nix/store/v39c0h6xv6hvki2k1bsyp5n090q8y2bp-clang-wrapper-16.0.6/bin/clang
```
