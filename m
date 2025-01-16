From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Thu, 16 Jan 2025 06:55:47 +0000
Message-ID: <371840.rc1917841349@nixpkgs.nixlore.dev>
In-Reply-To: <371840.rc1906105755@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev> <371840.rc1906105755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#discussion_r1917841349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tivars/default.nix b/pkgs/development/python-modules/tivars/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "tivars" ];
> +
> +  meta = {
> +    description = "A Python library for interacting with TI-(e)z80 (82/83/84 series) calculator files";

Not yet apparently.
