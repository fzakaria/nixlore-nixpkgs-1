From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/unifi: Add the ability to specify extra JVM options
Date: Sun, 12 Nov 2023 00:39:40 +0000
Message-ID: <266528.rc1390309703@nixpkgs.nixlore.dev>
In-Reply-To: <266528.rc1390296994@nixpkgs.nixlore.dev>
References: <266528@nixpkgs.nixlore.dev> <266528.rc1390296994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266528#discussion_r1390309703
X-GitHub-Login: lucasbergman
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

That was a funny plot twist. I've now retconned the first commit (now 2bc02c0) to push in the right direction instead.
