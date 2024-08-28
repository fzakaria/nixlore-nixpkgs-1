From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Wed, 28 Aug 2024 13:36:10 +0000
Message-ID: <337855.rc1734692865@nixpkgs.nixlore.dev>
In-Reply-To: <337855.rc1734013957@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev> <337855.rc1734013957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#discussion_r1734692865
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -17,16 +17,16 @@
>  
>  buildPythonPackage rec {
>    pname = "av";
> -  version = "12.3.0";
> +  version = "12.3.0-unstable-2024-08-19";

Yep, per the PR and commit message – it’s scheduled for the start of September, before the next staging cycle will start, hence this being a draft for now. The reason to do this at the same time is to deal with the vast majority of FFmpeg 7 problems at once, Python system included, rather than stretching it out over multiple cycles.
