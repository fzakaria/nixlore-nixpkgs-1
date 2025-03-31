From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis_5-bin: rename from ocis-bin
Date: Mon, 31 Mar 2025 09:52:19 +0000
Message-ID: <394598.rc2020734171@nixpkgs.nixlore.dev>
In-Reply-To: <394598.rc2020153652@nixpkgs.nixlore.dev>
References: <394598@nixpkgs.nixlore.dev> <394598.rc2020153652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394598#discussion_r2020734171
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -7,6 +7,7 @@
>  
>  let
>    inherit (lib) types;
> +  inherit (config.system) stateVersion;

Alrighty, it is simple enough to remove it. Done.
