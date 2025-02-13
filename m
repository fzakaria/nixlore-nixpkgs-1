From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:56:41 +0000
Message-ID: <381653.rc1954187553@nixpkgs.nixlore.dev>
In-Reply-To: <381653.rc1954176945@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev> <381653.rc1954176945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#discussion_r1954187553
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dependencies = with python3Packages; [
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    gettext
> +    git

Only build-time.
