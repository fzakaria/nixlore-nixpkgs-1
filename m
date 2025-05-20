From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 10:45:13 +0000
Message-ID: <407981.rc2097638800@nixpkgs.nixlore.dev>
In-Reply-To: <407981.rc2097562077@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.rc2097562077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097638800
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +      cacheDir = lib.mkOption {
> +        default = "filebrowser";
> +        description = ''
> +          The directory below `/var/cache` where FileBrowser stores its cache.
> +        '';
> +        type = types.nullOr types.str;
> +      };

Yeah, on second thought, I agree. I just removed those options.
