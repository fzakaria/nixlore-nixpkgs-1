From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 14:10:09 +0000
Message-ID: <343919.rc1771520454@nixpkgs.nixlore.dev>
In-Reply-To: <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1771520454
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  dcw-gmt,
> +  gshhg-gmt,
> +  libxml2,
> +}:
> +/*
> +  The onus is on the user to also install:
> +   - ffmpeg for webm or mp4 output
> +   - graphicsmagick for gif output

What are your thoughts on offering the flags `withFFmpeg` and `withGraphicsMagick`, to make it easier for users to these dependencies if they want to?
