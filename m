From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 11 Feb 2025 16:02:33 +0000
Message-ID: <373576.rc1951131010@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1917422114@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1917422114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1951131010
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +41,31 @@ in
>          '';
>        };
>  
> +      settings = lib.mkOption {
> +        inherit (settingsFormat) type;
> +        description = "An attribute set containing Sonarr configuration settings.";

That makes sense @ambroisie. Is a more secure option using [LoadCredential](https://systemd.io/CREDENTIALS/)?
