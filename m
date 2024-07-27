From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Sat, 27 Jul 2024 00:43:06 +0000
Message-ID: <326623.rc1693710453@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693662693@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693662693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693710453
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,116 @@
> [...]
> +              freeformType = json.type;
> +              options = {
> +                systemd_resolved = mkOption {
> +                  type = bool;
> +                  description = "Whether to use systemd-resolved integration";
> +                  default = config.services.resolved.enable;
> +                  defaultText =
> +                    literalExpression "config.services.resolved.enable";

(see note above about `nixfmt-rfc-style`)
