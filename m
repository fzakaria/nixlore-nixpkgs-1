From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Tue, 12 Nov 2024 01:18:57 +0000
Message-ID: <354396.rc1837360472@nixpkgs.nixlore.dev>
In-Reply-To: <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1837360472
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  ffmpeg_7-headless,
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,

Nit: unused.
