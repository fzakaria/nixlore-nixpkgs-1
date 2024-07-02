From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Tue, 02 Jul 2024 12:17:24 +0000
Message-ID: <299624.rc1662412206@nixpkgs.nixlore.dev>
In-Reply-To: <299624.patch.e68450a152e6@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.patch.e68450a152e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1662412206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
> @@ -1,51 +1,37 @@
> [...]
> -      homepage = "https://fprint.freedesktop.org/";
> -      description = "fprintd built with libfprint-tod to support Touch OEM Drivers";
> -      license = lib.licenses.gpl2Plus;
> -      platforms = lib.platforms.linux;
> -      maintainers = with lib.maintainers; [ hmenke ];
> -    };
> -  })
> +  meta = {

Is this recursively updated, as in we retain the other meta attributes?
