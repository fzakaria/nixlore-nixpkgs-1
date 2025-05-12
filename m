From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Mon, 12 May 2025 17:01:06 +0000
Message-ID: <398667.rc2085097450@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2047092300@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2047092300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2085097450
X-GitHub-Login: StealthBadger747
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

@igor-ramazanov I've been working on adding support for headplane to interpret paths https://github.com/tale/headplane/compare/main...StealthBadger747:headplane:main

I'll have to coordinate with @tale at some point to get these changes in without conflicting with the upcoming release.
