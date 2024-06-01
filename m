From: "Luis-Licea" <Luis-Licea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 01 Jun 2024 03:28:46 +0000
Message-ID: <311189.rc1623135419@nixpkgs.nixlore.dev>
In-Reply-To: <311189.rc1605953497@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.rc1605953497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1623135419
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -0,0 +1,27 @@
> [...]
> +  options.programs.localsend = {
> +    enable = mkEnableOption (mdDoc "localsend");
> +
> +    openFirewall = mkOption {
> +      description = mdDoc ''
> +        Whether to open the firewall port ${firewallPort} for receiving files.
> +      '';
> +      default = false;

Good point. Changed to `true`.
