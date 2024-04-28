From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Sun, 28 Apr 2024 03:18:05 +0000
Message-ID: <304476.rc1582004472@nixpkgs.nixlore.dev>
In-Reply-To: <304476.rc1582004108@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.rc1582004108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1582004472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1578,9 +1578,8 @@ with pkgs;
>    aefs = callPackage ../tools/filesystems/aefs { };
>  
>    aegisub = callPackage ../by-name/ae/aegisub/package.nix ({
> -    boost = boost179;
> -    luajit = luajit.override { enable52Compat = true; };
> -    wxGTK = wxGTK32;
> +    ffmpeg = ffmpeg;
> +    wxGTK = wxGTK31;

I prefer waiting the upstream to update this.
