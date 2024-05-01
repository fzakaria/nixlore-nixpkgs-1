From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.manga-reader: init at unstable-2024-03-17
Date: Wed, 01 May 2024 10:43:23 +0000
Message-ID: <298932.rc1586161943@nixpkgs.nixlore.dev>
In-Reply-To: <298932.rc1586122445@nixpkgs.nixlore.dev>
References: <298932@nixpkgs.nixlore.dev> <298932.rc1586122445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298932#discussion_r1586161943
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, unstableGitUpdater, buildLua }:
> +
> +buildLua rec {
> +  pname = "manga-reader";
> +
> +  version = "unstable-2024-03-17";

Thank you for taking your time and forwarding me the source and commands! I have made the changes as noted.
