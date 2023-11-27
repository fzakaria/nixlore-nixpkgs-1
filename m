From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Mon, 27 Nov 2023 21:21:31 +0000
Message-ID: <270215.rc1406762011@nixpkgs.nixlore.dev>
In-Reply-To: <270215.rc1406085210@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev> <270215.rc1406085210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1406762011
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

Yeah. Anyone feel up for it? I really don't know my way around the python ecosystem and don't feel comfortable putting myself in there.
