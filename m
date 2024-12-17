From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: add options to supply secrets to connection profiles based on secret files
Date: Tue, 17 Dec 2024 16:35:29 +0000
Message-ID: <352960.rc1888850693@nixpkgs.nixlore.dev>
In-Reply-To: <352960.rc1888625448@nixpkgs.nixlore.dev>
References: <352960@nixpkgs.nixlore.dev> <352960.rc1888625448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352960#discussion_r1888850693
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nm-file-secret-agent.nix b/nixos/modules/services/networking/nm-file-secret-agent.nix
> @@ -0,0 +1,135 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +with lib;

done so
