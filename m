From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Sun, 09 Jun 2024 14:20:20 +0000
Message-ID: <318525.rc1632311413@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1632311413
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -234,6 +234,8 @@ mapAliases ({
>    clang_10 = throw "clang_10 has been removed from nixpkgs"; # Added 2024-01-26
>    clang_11 = throw "clang_11 has been removed from nixpkgs"; # Added 2023-01-24
>  
> +  clash-verge-rev = throw "clash-verge-rev has been renamed to clash-verge"; # Added 2024-06-09

I think aliasing `clash-verge` to `clash-verge-rev` would be more ideal, they are different projects and it could cause confusion.
