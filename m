From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis_5-bin: rename from ocis-bin
Date: Sun, 30 Mar 2025 13:18:01 +0000
Message-ID: <394598.rc2020155603@nixpkgs.nixlore.dev>
In-Reply-To: <394598.rc2020153652@nixpkgs.nixlore.dev>
References: <394598@nixpkgs.nixlore.dev> <394598.rc2020153652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394598#discussion_r2020155603
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -7,6 +7,7 @@
>  
>  let
>    inherit (lib) types;
> +  inherit (config.system) stateVersion;

if it's not too much work... in general it's better to keep such changes in the commits that use them, makes the diffs and `git blame`s a little clearer -- though I doubt this will prevent the committers from merging your PR as it's pretty minor in this case
