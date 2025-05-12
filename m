From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Mon, 12 May 2025 22:22:53 +0000
Message-ID: <398667.rc2085617532@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2047092300@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2047092300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2085617532
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +        options = {
> +          enable = mkEnableOption "headplane-agent";
> +          package = mkPackageOption pkgs "headplane-agent" { };
> +          settings = mkOption {
> +            type = types.attrsOf [
> +              types.str
> +              types.bool
> +            ];

@StealthBadger747 Nice and thanks! Feel free to tag me when you a open PR. Those, better module options, then could be reused to address review comments here.
