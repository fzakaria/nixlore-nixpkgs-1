From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:11:11 +0000
Message-ID: <386013.rc1976405616@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976404800@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976404800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976405616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symbolic/default.nix b/pkgs/development/python-modules/symbolic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cargo,
> +  milksnake,
> +  cffi,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "symbolic";
> +  version = "10.2.1";

Alright. In that case I would suggest to write that as comment next to the version, and put glitchtip in passthru.tests.
