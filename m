From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-cmdb: init at 1.31, python3Packages.jsonxs: init at 0.6
Date: Thu, 06 Jun 2024 08:32:01 +0000
Message-ID: <317405.rc1629019743@nixpkgs.nixlore.dev>
In-Reply-To: <317405.rc1628863904@nixpkgs.nixlore.dev>
References: <317405@nixpkgs.nixlore.dev> <317405.rc1628863904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317405#discussion_r1629019743
X-GitHub-Login: tie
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

Fixed.
