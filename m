From: "Luis-Licea" <Luis-Licea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 01 Jun 2024 03:29:47 +0000
Message-ID: <311189.rc1623135497@nixpkgs.nixlore.dev>
In-Reply-To: <311189.rc1608296105@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.rc1608296105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1623135497
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ...
> +}:
> +with lib; let
> +  cfg = config.programs.localsend;
> +  firewallPort = 53317;
> +in {
> +  options.programs.localsend = {
> +    enable = mkEnableOption (mdDoc "localsend");

Removed `mdDoc`.
