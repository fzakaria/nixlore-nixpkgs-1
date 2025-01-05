From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.midea_ac_lan: use maintained fork
Date: Sun, 05 Jan 2025 18:41:14 +0000
Message-ID: <371213.rc1903320644@nixpkgs.nixlore.dev>
In-Reply-To: <371213.patch.12672f38a154@nixpkgs.nixlore.dev>
References: <371213@nixpkgs.nixlore.dev> <371213.patch.12672f38a154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371213#discussion_r1903320644
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commonregex/default.nix b/pkgs/development/python-modules/commonregex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "commonregex";
> +  version = "1.5.4";
> +  format = "setuptools";

pls
