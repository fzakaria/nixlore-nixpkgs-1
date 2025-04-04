From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 04 Apr 2025 03:30:19 +0000
Message-ID: <394995.rc2028033702@nixpkgs.nixlore.dev>
In-Reply-To: <394995.rc2027786411@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.rc2027786411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2028033702
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,140 @@
> [...]
> +              node_id = config.networking.hostName;
> +            };
> +          }
> +        '';
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            listener.tcp = {

Yes, I realized, I'm thinking of how to do it properly.
