From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: 0.5.1-unstable-2024-10-30 -> 0.6.1
Date: Thu, 02 Jan 2025 22:23:42 +0000
Message-ID: <359835.rc1901313912@nixpkgs.nixlore.dev>
In-Reply-To: <359835.patch.82c0b6fd09a8@nixpkgs.nixlore.dev>
References: <359835@nixpkgs.nixlore.dev> <359835.patch.82c0b6fd09a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359835#discussion_r1901313912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
> @@ -12,23 +12,22 @@
> [...]
> -      rev = "143eb70bee92e8225028ea00b69735a28e8c088d";
> -      hash = "sha256-6XGKz/OKHd80yX9a4rlvc9RZjBB6ao+jiO5Vlcc0ohE=";
> +      rev = "v${version}";
> +      hash = "sha256-iQ+Vv9kx/pWHoa/WZChBK+FD2r1avzWWz57bnnzRjUg=";
>      };
>  
>      # `Cargo.lock` has git dependencies, meaning can't use `cargoHash`
>      cargoLock = {

We should switch to cargoVendor
