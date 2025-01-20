From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wa-crypt-tools: init at 0.1.0
Date: Mon, 20 Jan 2025 23:20:23 +0000
Message-ID: <375361.rc1922906123@nixpkgs.nixlore.dev>
In-Reply-To: <375361.patch.1bf1dfdbced3@nixpkgs.nixlore.dev>
References: <375361@nixpkgs.nixlore.dev> <375361.patch.1bf1dfdbced3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375361#discussion_r1922906123
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "wa_crypt_tools";
> +  version = "0.1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-E/k2lKxlBxUDnfbeELHBi3sML3T+BQJ3zPHh4hGviJ4=";
> +  };

prefer fetchFromGitHub
