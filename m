From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pysmi: 0.3.4 -> 1.4.4; python312Packages.pysnmp: 4.4.2 -> 6.2.2
Date: Sun, 01 Sep 2024 05:43:16 +0000
Message-ID: <328047.rc1739979002@nixpkgs.nixlore.dev>
In-Reply-To: <328047@nixpkgs.nixlore.dev>
References: <328047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328047#discussion_r1739979002
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -540,6 +540,8 @@ in python.pkgs.buildPythonApplication rec {
>        src = ./patches/ffmpeg-path.patch;
>        ffmpeg = "${lib.getBin ffmpeg-headless}/bin/ffmpeg";
>      })
> +
> +    ./patches/pysnmp-compat.patch

also no longer needed
