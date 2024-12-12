From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cinnamon: Do not set QT_QPA_PLATFORMTHEME
Date: Thu, 12 Dec 2024 10:22:00 +0000
Message-ID: <364267.rc1881791374@nixpkgs.nixlore.dev>
In-Reply-To: <364267.rc1881666476@nixpkgs.nixlore.dev>
References: <364267@nixpkgs.nixlore.dev> <364267.rc1881666476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364267#discussion_r1881791374
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -220,13 +220,6 @@ in
>        programs.bash.vteIntegration = mkDefault true;
>        programs.zsh.vteIntegration = mkDefault true;
>  
> -      # Qt application style
> -      qt = {
> -        enable = mkDefault true;

Well I think this module is no longer responsible for that :shrug:
