From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Mon, 17 Mar 2025 17:13:55 +0000
Message-ID: <387750.rc1999269361@nixpkgs.nixlore.dev>
In-Reply-To: <387750.rc1999247530@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.rc1999247530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r1999269361
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  nix-update-script,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "pixelflasher";
> +  version = "7.11.1.0";
> +  pyproject = false;

Looking at the docs, I think you are right. `format = "other"` would be the negative of `format = "pyproject"`
