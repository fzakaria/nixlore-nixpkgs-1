From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Thu, 05 Sep 2024 12:42:58 +0000
Message-ID: <270215.rc1745440829@nixpkgs.nixlore.dev>
In-Reply-To: <270215.rc1406085210@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev> <270215.rc1406085210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1745440829
X-GitHub-Login: jtrees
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

@Lurkki14 I added myself as a maintainer.

@SuperSandro2000 I added the check.
