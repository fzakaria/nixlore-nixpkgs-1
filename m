From: "amuricys" <amuricys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.mitmproxy-macos
Date: Tue, 11 Jun 2024 09:33:59 +0000
Message-ID: <291753.c2160257261@nixpkgs.nixlore.dev>
In-Reply-To: <291753@nixpkgs.nixlore.dev>
References: <291753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291753#issuecomment-2160257261
X-GitHub-Login: amuricys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also getting it:

```
nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (1.03 MiB download, 8.17 MiB unpacked):
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/7a56nns2g9wnic8d2yd1np1wj5y8z9y9-source`
 ```
