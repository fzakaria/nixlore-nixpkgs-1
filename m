From: "senseab" <senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Thu, 02 Jan 2025 00:39:25 +0000
Message-ID: <356098.rc1900485586@nixpkgs.nixlore.dev>
In-Reply-To: <356098.rc1899547011@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.rc1899547011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1900485586
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,169 @@
> [...]
> +      default = [ ];
> +      description = "simple auth user and password (default [])";
> +    };
> +
> +    privilegedIPList = mkOption {
> +      default = [ ];
> +      type = types.listOf types.str;
> +      description = "privileged IP list";

I have updated the code, see the latest version
