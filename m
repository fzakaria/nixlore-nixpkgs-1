From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] influxdb: 1.10.7 -> 1.12.0, influxdb2: 2.7.6 -> 2.7.12
Date: Wed, 11 Jun 2025 04:55:40 +0000
Message-ID: <410939.rc2139188958@nixpkgs.nixlore.dev>
In-Reply-To: <410939.patch.3b72abe098aa@nixpkgs.nixlore.dev>
References: <410939@nixpkgs.nixlore.dev> <410939.patch.3b72abe098aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410939#discussion_r2139188958
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -14,20 +14,20 @@
>  }:
>  
>  let
> -  version = "2.7.6";
> -  ui_version = "OSS-v2.7.1";
> -  libflux_version = "0.194.5";
> +  version = "2.7.11";

[v2.7.12](https://github.com/influxdata/influxdb/releases/tag/v2.7.12) is out now so the `flux` versions can be in-sync again.
