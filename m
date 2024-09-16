From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotter: 0.13.2-unstable-2024-08-02 -> 0.13.3
Date: Mon, 16 Sep 2024 17:06:25 +0000
Message-ID: <335357.rc1761529420@nixpkgs.nixlore.dev>
In-Reply-To: <335357.patch.cbb1ba93141d@nixpkgs.nixlore.dev>
References: <335357@nixpkgs.nixlore.dev> <335357.patch.cbb1ba93141d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335357#discussion_r1761529420
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotter/package.nix b/pkgs/by-name/do/dotter/package.nix
> @@ -11,7 +11,7 @@
>  
>  rustPlatform.buildRustPackage {

```suggestion
rustPlatform.buildRustPackage rec {
```
