From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 21:25:52 +0000
Message-ID: <425068.rc2208723763@nixpkgs.nixlore.dev>
In-Reply-To: <425068.patch.b68cc636d3d1@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.patch.b68cc636d3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208723763
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/update.sh b/pkgs/by-name/ri/river/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bash common-updater-scripts gnused nixfmt-rfc-style zon2nix

Was `zon2nix` removed by mistake?
