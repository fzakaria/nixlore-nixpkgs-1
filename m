From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centerim: drop
Date: Fri, 18 Apr 2025 07:46:30 +0000
Message-ID: <399608.rc2050290088@nixpkgs.nixlore.dev>
In-Reply-To: <399608.rc2049908994@nixpkgs.nixlore.dev>
References: <399608@nixpkgs.nixlore.dev> <399608.rc2049908994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399608#discussion_r2050290088
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -392,6 +392,7 @@ mapAliases {
>    cargo-inspect = throw "'cargo-inspect' has been removed due to lack of upstream maintenance. Upstream recommends cargo-expand."; # Added 2025-01-26
>    cargo-web = throw "'cargo-web' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
>    cawbird = throw "cawbird has been abandoned upstream and is broken anyways due to Twitter closing its API";
> +  centerim = throw "centerim has been removed due to upstream disappearing";

Thanks!
