From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Wed, 21 May 2025 20:16:26 +0000
Message-ID: <406611.rc2101086667@nixpkgs.nixlore.dev>
In-Reply-To: <406611.rc2094235912@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.rc2094235912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2101086667
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-udev-rules/package.nix b/pkgs/by-name/he/heimdall-udev-rules/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +      (builtins.removeAttrs heimdall.meta [
> +        "broken"
> +        "mainProgram"
> +      ])
> +      // {
> +        description = "udev rules for download mode on Samsung mobile devices";
> +        platforms = lib.platforms.linux;
> +      };

Added udev output
