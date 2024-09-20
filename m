From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Fri, 20 Sep 2024 20:14:06 +0000
Message-ID: <342188.rc1769203688@nixpkgs.nixlore.dev>
In-Reply-To: <342188.rc1760956594@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev> <342188.rc1760956594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#discussion_r1769203688
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/options.nix b/pkgs/by-name/bo/bochs/options.nix
> @@ -0,0 +1,17 @@
> [...]
> +  stdenv,
> +  ...
> +}:
> +
> +{
> +  options = {
> +    interfaces = lib.mkOption {
> +      default = [ "SDL2" "term" "wx" "x11" ];

I like to use Bochs expression as a "test+documentation" example.
I wanna try that settings-like approach just for the docs.
