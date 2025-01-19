From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Sun, 19 Jan 2025 12:33:38 +0000
Message-ID: <375030.rc1921543833@nixpkgs.nixlore.dev>
In-Reply-To: <375030@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#discussion_r1921543833
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/doc/default.nix b/pkgs/tools/package-management/lix/doc/default.nix
> @@ -1,14 +1,18 @@
> [...]
>    src,
>    rustPlatform,
>    version,
>    cargoHash ? null,
>    cargoLock ? null,
>  }:
> -
> +let

all change of this file should disappear and this file should only be kept for <2.92 compat
