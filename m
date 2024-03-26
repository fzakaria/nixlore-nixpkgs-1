From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Initial Prometheus DNSSEC Exporter package, module and test
Date: Tue, 26 Mar 2024 16:07:16 +0000
Message-ID: <299230.rc1539566963@nixpkgs.nixlore.dev>
In-Reply-To: <299230.patch.2dcf1869ef39@nixpkgs.nixlore.dev>
References: <299230@nixpkgs.nixlore.dev> <299230.patch.2dcf1869ef39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299230#discussion_r1539566963
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
> +
> +buildGoModule rec {
> +  pname = "prometheus-dnssec-exporter";
> +  version = "b638685ed8d5919a88b45e85b3aec702f0fcc393";

```suggestion
  version = "0-unstable-2023-03-05";
```
