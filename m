From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Mon, 06 Jan 2025 01:22:04 +0000
Message-ID: <357145.rc1903395521@nixpkgs.nixlore.dev>
In-Reply-To: <357145.patch.60b69732ddc7@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.patch.60b69732ddc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1903395521
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "Utilities for working with HFS filesystems";
> +    longDescription = ''
> +      A set of utilities for interacting with Apple's MacOS-9-era filesystem, HFS.
> +      Useful for extracting data from classic MacOS CD-ROMs and HFS-formatted disk images.
> +    '';
> +    platforms = lib.platforms.linux;

Should this be lib.platforms.linux or lib.platforms.darwin? Is this application meant for Linux or MacOS?
