From: "chrnola" <chrnola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.mitmproxy-macos
Date: Sun, 24 Mar 2024 22:17:02 +0000
Message-ID: <291753.c2016964165@nixpkgs.nixlore.dev>
In-Reply-To: <291753@nixpkgs.nixlore.dev>
References: <291753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291753#issuecomment-2016964165
X-GitHub-Login: chrnola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` is similarly affected. I get the same exact error on:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
