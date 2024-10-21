From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtrack_2022_3: drop
Date: Mon, 21 Oct 2024 11:26:23 +0000
Message-ID: <349356.rc1808603481@nixpkgs.nixlore.dev>
In-Reply-To: <349356.patch.6b4ac7dc1128@nixpkgs.nixlore.dev>
References: <349356@nixpkgs.nixlore.dev> <349356.patch.6b4ac7dc1128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349356#discussion_r1808603481
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1775,6 +1775,7 @@ mapAliases {
>    yafaray-core = libyafaray; # Added 2022-09-23
>    yarn2nix-moretea-openssl_1_1 = throw "'yarn2nix-moretea-openssl_1_1' has been removed."; # Added 2023-02-04
>    yi = throw "'yi' has been removed, as it was broken and unmaintained"; # added 2024-05-09
> +  youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to youtrack."; # Added 2024-10-17

Nit: "update to youtrack" is a bit weird as you'd already be using youtrack. Perhaps it'd make more sense if it was called "the regular youtrack package" or "unversioned youtrack package".
