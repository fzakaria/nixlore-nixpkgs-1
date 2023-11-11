From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/unifi: Add the ability to specify extra JVM options
Date: Sat, 11 Nov 2023 22:52:09 +0000
Message-ID: <266528.rc1390296994@nixpkgs.nixlore.dev>
In-Reply-To: <266528.patch.07828dc05bcc@nixpkgs.nixlore.dev>
References: <266528@nixpkgs.nixlore.dev> <266528.patch.07828dc05bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266528#discussion_r1390296994
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -21,16 +23,16 @@ in
>      services.unifi.enable = mkOption {
>        type = types.bool;
>        default = false;
> -      description = lib.mdDoc ''
> +      description = mdDoc ''

It's actually the opposite that is recommended, see #208242.
