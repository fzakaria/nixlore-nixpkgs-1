From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: 7.1.32 -> 7.3.42
Date: Sun, 29 Dec 2024 18:07:22 +0000
Message-ID: <369145.rc1899172394@nixpkgs.nixlore.dev>
In-Reply-To: <369145.rc1899152332@nixpkgs.nixlore.dev>
References: <369145@nixpkgs.nixlore.dev> <369145.rc1899152332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369145#discussion_r1899172394
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4903,7 +4903,7 @@ self: super: with self; {
>  
>    formulaic = callPackage ../development/python-modules/formulaic { };
>  
> -  foundationdb71 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb71; };

https://github.com/NixOS/nixpkgs/pull/369145/files#diff-4878bf3fa499d7d0bab51ebe52427ba7ee884458535a7bbae5e31f245994dbf8
