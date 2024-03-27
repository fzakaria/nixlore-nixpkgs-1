From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix version
Date: Wed, 27 Mar 2024 11:17:47 +0000
Message-ID: <296121.rc1540916355@nixpkgs.nixlore.dev>
In-Reply-To: <296121.patch.152a09ad19c7@nixpkgs.nixlore.dev>
References: <296121@nixpkgs.nixlore.dev> <296121.patch.152a09ad19c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296121#discussion_r1540916355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -19,7 +19,7 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "kanidm";
> -  version = "1.1.0-rc.16";
> +  version = "1.1.0-rc.16-unstable-2024-03-02";

```suggestion
  version = "1.1.0-rc.16-5-g4c88d6b27";
```
