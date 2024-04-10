From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Wed, 10 Apr 2024 08:46:11 +0000
Message-ID: <301771.rc1559080801@nixpkgs.nixlore.dev>
In-Reply-To: <301771.rc1555539685@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev> <301771.rc1555539685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#discussion_r1559080801
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -134,6 +134,17 @@ in
>        description = lib.mdDoc "Whether all users can write to the consumption dir.";
>      };
>  
> +    createDirs = mkOption {

Refactored, thanks for the feedback.
