From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gzdoom: add darwin support
Date: Fri, 14 Feb 2025 23:45:16 +0000
Message-ID: <382087.rc1956885763@nixpkgs.nixlore.dev>
In-Reply-To: <382087.patch.f01992f743bb@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev> <382087.patch.f01992f743bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087#discussion_r1956885763
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
> @@ -107,21 +125,4 @@ stdenv.mkDerivation rec {
> [...]
> -    license = lib.licenses.gpl3Plus;
> -    platforms = lib.platforms.linux;
> -    maintainers = with lib.maintainers; [
> -      azahi
> -      lassulus
> -      Gliczy
> -    ];
> -  };

Why is this moved?
