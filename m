From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 08:00:15 +0000
Message-ID: <396416.rc2030073527@nixpkgs.nixlore.dev>
In-Reply-To: <396416.rc2030046753@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.rc2030046753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030073527
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -120,40 +120,15 @@ in
> [...]
>      variant = "macport";
> -    rev = "emacs-29.1-mac-10.0";
> -    hash = "sha256-TE829qJdPjeOQ+kD0SfyO8d5YpJjBge/g+nScwj+XVU=";
> +    rev = "emacs-29.4-mac-10.1";
> +    hash = "sha256-8OQ+fon9tclbh/eUJ09uqKfMaz9M77QnLIp2R8QB6Ic=";
> +    patches = _: [
> +      ./CVE-2024-53920.patch
> +      ./CVE-2025-1244.patch

When I tried to fetch one of the patches from the Emacs source repo a certain hunk was rejected. I will try from Gentoo patches :)
