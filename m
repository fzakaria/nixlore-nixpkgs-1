From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtklock: init
Date: Fri, 28 Feb 2025 08:51:47 +0000
Message-ID: <383430.rc1975037610@nixpkgs.nixlore.dev>
In-Reply-To: <383430.rc1967253133@nixpkgs.nixlore.dev>
References: <383430@nixpkgs.nixlore.dev> <383430.rc1967253133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383430#discussion_r1975037610
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/gtklock.nix b/nixos/modules/programs/wayland/gtklock.nix
> @@ -0,0 +1,74 @@
> [...]
> +{
> +  options.programs.gtklock = {
> +    enable = mkEnableOption "gtklock, a GTK-based lockscreen for Wayland";
> +
> +    package = mkPackageOption pkgs "gtklock" { };
> +
> +    config = mkOption {
> +      type = types.submodule {

Nevermind that, I see now that some modules use their own config sections.
