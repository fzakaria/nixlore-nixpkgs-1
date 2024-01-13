From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: init at 1.17.3
Date: Sat, 13 Jan 2024 02:56:23 +0000
Message-ID: <280643.rc1451121792@nixpkgs.nixlore.dev>
In-Reply-To: <280643.patch.9dd6f8446d99@nixpkgs.nixlore.dev>
References: <280643@nixpkgs.nixlore.dev> <280643.patch.9dd6f8446d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280643#discussion_r1451121792
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  preBuild = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "setuptools==69.0.2" "setuptools" \
> +      --replace "wheel==0.42.0" "wheel"
> +  '';
> +
> +  doCheck = false;

no tests ?
