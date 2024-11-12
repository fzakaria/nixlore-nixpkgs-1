From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Tue, 12 Nov 2024 19:01:18 +0000
Message-ID: <353392.rc1838621086@nixpkgs.nixlore.dev>
In-Reply-To: <353392.patch.393495aa442c@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.patch.393495aa442c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1838621086
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luna-usb/default.nix b/pkgs/development/python-modules/luna-usb/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      owner = "amaranth-lang";
> +      repo = "amaranth";
> +      rev = "refs/tags/v${version}";
> +      sha256 = "sha256-VMgycvxkphdpWIib7aZwh588En145RgYlG2Zfi6nnDo=";
> +    };
> +
> +    postPatch = null;
> +  };

Same question as my above comment. Also, I'm not a fan of the duplication here.
