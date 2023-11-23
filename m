From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lpc-checksum: init at 3.0.0
Date: Thu, 23 Nov 2023 00:53:36 +0000
Message-ID: <268561.rc1402830515@nixpkgs.nixlore.dev>
In-Reply-To: <268561.rc1402777421@nixpkgs.nixlore.dev>
References: <268561@nixpkgs.nixlore.dev> <268561.rc1402777421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268561#discussion_r1402830515
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lpc-checksum/default.nix b/pkgs/development/python-modules/lpc-checksum/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lpc-checksum";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Fixed.
