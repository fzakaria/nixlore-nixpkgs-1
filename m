From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Thu, 01 May 2025 13:14:45 +0000
Message-ID: <379994.rc2070256194@nixpkgs.nixlore.dev>
In-Reply-To: <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2070256194
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  wl-clipboard,
> +  writeShellScript,
> +
> +  enableCuda ? config.cudaSupport,
> +}:
> +ags.bundle {
> +  pname = "hyprpanel";
> +  version = "unstable-2025-02-17";

This is a convention:
```suggestion
  version = "0-unstable-2025-02-17";
```
