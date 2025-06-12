From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Thu, 12 Jun 2025 01:55:18 +0000
Message-ID: <393261.rc2141369270@nixpkgs.nixlore.dev>
In-Reply-To: <393261.rc2117148831@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.rc2117148831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2141369270
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile-easyeda2ato/default.nix b/pkgs/development/python-modules/atopile-easyeda2ato/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "atopile-easyeda2ato";
> +  version = "0.9.5";
> +  pyproject = true;
> +
> +  # repo version does not match

Well honestly no clue why i added that comment, very probably outdated
