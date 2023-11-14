From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator-rs: init at 0.7.6
Date: Tue, 14 Nov 2023 06:30:02 +0000
Message-ID: <267371.rc1392047075@nixpkgs.nixlore.dev>
In-Reply-To: <267371.r1728996264@nixpkgs.nixlore.dev>
References: <267371@nixpkgs.nixlore.dev> <267371.r1728996264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267371#discussion_r1392047075
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authenticator-rs/fix-install.patch b/pkgs/by-name/au/authenticator-rs/fix-install.patch
> @@ -0,0 +1,133 @@
> [...]
> +--- a/README.md
> ++++ b/README.md
> +@@ -63,7 +63,7 @@ Download from the [release](https://github.com/grumlimited/authenticator-rs/rele
> + 
> + #### Arch Linux
> + 
> +-Authenticator RS is also available from [AUR](https://aur.archlinux.org/packages/authenticator-rs-bin/). Or from the release page:
> ++Authenticator is also available from [AUR](https://aur.archlinux.org/packages/authenticator-rs-bin/). Or from the release page:

This diff is also not necessary.
