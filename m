From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 14 Jan 2025 21:07:48 +0000
Message-ID: <373576.rc1915600060@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1915506775@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1915506775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1915600060
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +36,31 @@ in
>          '';
>        };
>  
> +      settings = lib.mkOption {
> +        inherit (settingsFormat) type;
> +        description = "An attribute set containing Sonarr configuration settings.";
> +        default = { };

I'm not sure what to do about the "this affects _some_ of the applications config" issue -- I was just thinking out loud.
