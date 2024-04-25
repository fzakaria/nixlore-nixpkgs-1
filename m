From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Thu, 25 Apr 2024 20:40:53 +0000
Message-ID: <289750.rc1580098911@nixpkgs.nixlore.dev>
In-Reply-To: <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev> <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#discussion_r1580098911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,181 @@
> [...]
> +      description = "Number of image processes.";
> +    };
> +
> +    disableThumbnails = mkEnableOption "Disable image thumbnails.";
> +    disablePreviewResize = mkEnableOption "Disable resize of image previews.";
> +    disableCommandRunner = mkEnableOption "Disable the Command Runner feature.";
> +    disableTypeDetectionByHeader = mkEnableOption
> +      "Disable file type detection by reading file headers.";

The description of those will be prefixed with ``Wether to enable`` which I don't think the description considered.
