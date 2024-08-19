From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Mon, 19 Aug 2024 11:07:08 +0000
Message-ID: <329938.rc1721619810@nixpkgs.nixlore.dev>
In-Reply-To: <329938.rc1720893259@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev> <329938.rc1720893259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#discussion_r1721619810
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -59,13 +62,16 @@ stdenv.mkDerivation rec {
>      pkg-config
>      vala
>      wrapGAppsHook3
> +    cmake
> +    umockdev

Thanks
