From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: 0.2.0 -> 0.3.0
Date: Wed, 24 Apr 2024 12:45:12 +0000
Message-ID: <303119.rc1577821982@nixpkgs.nixlore.dev>
In-Reply-To: <303119.patch.68ed9da5e3ef@nixpkgs.nixlore.dev>
References: <303119@nixpkgs.nixlore.dev> <303119.patch.68ed9da5e3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303119#discussion_r1577821982
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -18,15 +18,20 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-1p6Y/8+ETaz7GQ8wsXLUTrk2dD0YN9ySOfwjRp2TSG4=";
> +    hash = "sha256-rbzVe2WNdHynJrnyJsKOOrV8yuuJ7QIuah3ZHWERSnA=";
>    };
>  
> +  patches = [
> +    # remove PAM file install check
> +    ./cmake.patch

Why the patch? Can't it be used as it is?
