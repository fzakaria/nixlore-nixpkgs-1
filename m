From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Mon, 02 Sep 2024 09:44:57 +0000
Message-ID: <270215.rc1740627953@nixpkgs.nixlore.dev>
In-Reply-To: <270215.rc1406085210@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev> <270215.rc1406085210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1740627953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durationpy/default.nix b/pkgs/development/python-modules/durationpy/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    sha256 = "sha256-XvlBa1J7UNci80ZVvs+3Xkkijrgvh7hV7RkRszFLVAg=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Module for converting between datetime.timedelta and Go's Duration strings";
> +    homepage = "https://github.com/icholy/durationpy";
> +    license = licenses.mit;
> +  };

This is also missing a pythonImportsCheck
