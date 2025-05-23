From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jnitrace: init at 3.3.1
Date: Fri, 23 May 2025 08:18:28 +0000
Message-ID: <392738.rc2104073432@nixpkgs.nixlore.dev>
In-Reply-To: <392738.rc2048502665@nixpkgs.nixlore.dev>
References: <392738@nixpkgs.nixlore.dev> <392738.rc2048502665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392738#discussion_r2104073432
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnitrace/package.nix b/pkgs/by-name/jn/jnitrace/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "3.3.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-b8azmlYbNEFSUN3MjqpUqNlBTKT0JTLpCVBkk9Rx7+0=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
