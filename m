From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fim: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 23:28:12 +0000
Message-ID: <370553.c2571788020@nixpkgs.nixlore.dev>
In-Reply-To: <370553@nixpkgs.nixlore.dev>
References: <370553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370553#issuecomment-2571788020
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pkgsCross.aarch64-multiplatform.fim
...
checking for libpng-config... no
```
native build has png support: would ideally also have png support when cross compiling (or at the very least, change up the `pngSupport` package option to reflect reality).
