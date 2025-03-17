From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix systemd-ssh changes
Date: Mon, 17 Mar 2025 08:59:44 +0000
Message-ID: <390565.rc1998257438@nixpkgs.nixlore.dev>
In-Reply-To: <390565.patch.4dcde98327cf@nixpkgs.nixlore.dev>
References: <390565@nixpkgs.nixlore.dev> <390565.patch.4dcde98327cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390565#discussion_r1998257438
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -618,7 +617,6 @@ in
>            restartTriggers = [ config.environment.etc."ssh/sshd_config".source ];
>  
>            serviceConfig = {
> -            Type = "notify";

I'm pretty sure this should work fine, but it's also fine for me to re-introduce this later.
