From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymodbustcp: init at 0.3.0
Date: Mon, 11 Aug 2025 06:47:35 +0000
Message-ID: <424357.rc2265827719@nixpkgs.nixlore.dev>
In-Reply-To: <424357.rc2263807916@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev> <424357.rc2263807916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357#discussion_r2265827719
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "pyModbusTCP" ];
> +
> +  meta = {
> +    description = "A simple Modbus/TCP client library for Python";

OK, done
