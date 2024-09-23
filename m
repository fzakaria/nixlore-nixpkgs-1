From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add withCdio option
Date: Mon, 23 Sep 2024 23:52:05 +0000
Message-ID: <344016.rc1772349517@nixpkgs.nixlore.dev>
In-Reply-To: <344016.patch.2e8eda249d78@nixpkgs.nixlore.dev>
References: <344016@nixpkgs.nixlore.dev> <344016.patch.2e8eda249d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344016#discussion_r1772349517
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -46,6 +46,7 @@
>  , withBs2b ? withFullDeps # bs2b DSP library
>  , withBzlib ? withHeadlessDeps
>  , withCaca ? withFullDeps # Textual display (ASCII art)
> +, withCdio ? withFullDeps && withGPL # Audio CD grabbing

This sounds like something we'd want in regular ffmpeg.

```suggestion
, withCdio ? withHeadlessDeps && withGPL # Audio CD grabbing
```
