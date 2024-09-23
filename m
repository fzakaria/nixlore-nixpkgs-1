From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 14:32:25 +0000
Message-ID: <343919.rc1771575642@nixpkgs.nixlore.dev>
In-Reply-To: <343919.rc1771520454@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.rc1771520454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1771575642
X-GitHub-Login: Bot-wxt1221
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

It was from old. I can't understand it anyway.
