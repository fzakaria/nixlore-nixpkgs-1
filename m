From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: 7.1.32 -> 7.3.42
Date: Sun, 29 Dec 2024 21:23:41 +0000
Message-ID: <369145.rc1899195103@nixpkgs.nixlore.dev>
In-Reply-To: <369145.rc1899152332@nixpkgs.nixlore.dev>
References: <369145@nixpkgs.nixlore.dev> <369145.rc1899152332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369145#discussion_r1899195103
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4903,7 +4903,7 @@ self: super: with self; {
>  
>    formulaic = callPackage ../development/python-modules/formulaic { };
>  
> -  foundationdb71 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb71; };

Huh, must've missed that. Feel free to mark this as resolved.
