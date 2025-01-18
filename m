From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Sat, 18 Jan 2025 14:53:39 +0000
Message-ID: <374771.rc1921085986@nixpkgs.nixlore.dev>
In-Reply-To: <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev> <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#discussion_r1921085986
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -43,6 +45,7 @@ rustPlatform.buildRustPackage rec {
>    checkFlags = [
>      # tries and fails to initialize gtk
>      "--skip=app::pages::thermals_page::fan_curve_frame::tests::set_get_curve"
> +    "--skip=tests::snapshot_everything"

Could you report this upstream and add a back reference?

Or at least a comment why this fails.
