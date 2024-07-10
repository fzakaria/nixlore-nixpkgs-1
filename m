From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Wed, 10 Jul 2024 16:16:23 +0000
Message-ID: <305027.rc1672607382@nixpkgs.nixlore.dev>
In-Reply-To: <305027.patch.ac8bb4e8ba11@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev> <305027.patch.ac8bb4e8ba11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#discussion_r1672607382
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -11,6 +11,11 @@ in
>      enable = mkEnableOption "Enable Handheld Daemon";
>      package = mkPackageOption pkgs "handheld-daemon" { };
>  
> +    ui = {
> +      enable = mkEnableOption "Handheld Daemon UI";

Can we have this default to use the same value as `handheld-daemon.enable`?
