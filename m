From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modprobed-db: init at 2.46
Date: Sun, 14 Jan 2024 05:22:40 +0000
Message-ID: <280831.rc1451659778@nixpkgs.nixlore.dev>
In-Reply-To: <280831.rc1451621355@nixpkgs.nixlore.dev>
References: <280831@nixpkgs.nixlore.dev> <280831.rc1451621355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280831#discussion_r1451659778
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +, fetchFromGitHub
> +, pkg-config
> +, libevdev
> +, kmod
> +, bash
> +, installShellFiles
> +}:
> +let

Staying consistent with other packages (plus it looks cleaner IMO)
