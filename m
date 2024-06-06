From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-cmdb: init at 1.31, python3Packages.jsonxs: init at 0.6
Date: Thu, 06 Jun 2024 06:45:19 +0000
Message-ID: <317405.rc1628863904@nixpkgs.nixlore.dev>
In-Reply-To: <317405.patch.909af8cf75be@nixpkgs.nixlore.dev>
References: <317405@nixpkgs.nixlore.dev> <317405.patch.909af8cf75be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317405#discussion_r1628863904
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-cmdb/package.nix b/pkgs/by-name/an/ansible-cmdb/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    buildPythonApplication;
> +
> +  pname = "ansible-cmdb";
> +  version = "1.31";
> +in
> +buildPythonApplication {
> +  inherit pname version;
> +  format = "setuptools";

`format` is deprecated, [to my knowledge](https://github.com/NixOS/nixpkgs/issues/253154). Use `pyproject = false` instead
