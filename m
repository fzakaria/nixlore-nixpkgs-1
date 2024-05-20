From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Mon, 20 May 2024 11:57:02 +0000
Message-ID: <312995.rc1606685679@nixpkgs.nixlore.dev>
In-Reply-To: <312995.rc1606316733@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.rc1606316733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1606685679
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      cp ropebwt2 $out/bin
> +    '';
> +  };
> +in
> +python3Packages.buildPythonApplication {
> +  name = "tiddit";
> +  version = "3.6.1";
> +  src = fetchFromGitHub {

What is the advantage of pyproject here, where there is only a setup.py ? The manual says it default to setuptools. Thanks,
