From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-omada-exporter: initial commit of package
Date: Fri, 01 Nov 2024 11:44:38 +0000
Message-ID: <304688.rc1825730739@nixpkgs.nixlore.dev>
In-Reply-To: <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
References: <304688@nixpkgs.nixlore.dev> <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304688#discussion_r1825730739
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-omada-exporter/package.nix b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "omada-exporter";
> +  version = "v0.13.0";

```suggestion
  version = "0.13.0";
```
