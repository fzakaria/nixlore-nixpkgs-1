From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Thu, 11 Jul 2024 09:59:14 +0000
Message-ID: <305027.rc1673751747@nixpkgs.nixlore.dev>
In-Reply-To: <305027.rc1672607382@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev> <305027.rc1672607382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#discussion_r1673751747
X-GitHub-Login: toast003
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

Sure thing
