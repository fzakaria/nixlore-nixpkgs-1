From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hound: restart service on changes
Date: Wed, 29 Jan 2025 15:20:04 +0000
Message-ID: <377611.rc1934087659@nixpkgs.nixlore.dev>
In-Reply-To: <377611.patch.4460c6bfe9e7@nixpkgs.nixlore.dev>
References: <377611@nixpkgs.nixlore.dev> <377611.patch.4460c6bfe9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377611#discussion_r1934087659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
> @@ -7,6 +7,13 @@
>  let
>    cfg = config.services.hound;
>    settingsFormat = pkgs.formats.json { };
> +  houndConfigFile = pkgs.writeTextFile {

Would have named that just configFile but otherwise LGTM
