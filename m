From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bauh: init at 0.10.7
Date: Sat, 06 Jul 2024 06:33:40 +0000
Message-ID: <301331.rc1667315734@nixpkgs.nixlore.dev>
In-Reply-To: <301331.patch.dbfc3602f503@nixpkgs.nixlore.dev>
References: <301331@nixpkgs.nixlore.dev> <301331.patch.dbfc3602f503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301331#discussion_r1667315734
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bauh/package.nix b/pkgs/by-name/ba/bauh/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "bauh";
> +  version = "0.10.7";
> +  pyproject = true;
> +
> +  src= fetchPypi{

Please use nixfmt-rfc-style
