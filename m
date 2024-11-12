From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Tue, 12 Nov 2024 19:00:04 +0000
Message-ID: <353392.rc1838619715@nixpkgs.nixlore.dev>
In-Reply-To: <353392.patch.93b0565dd223@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.patch.93b0565dd223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1838619715
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      owner = "amaranth-lang";
> +      repo = "amaranth";
> +      rev = "refs/tags/v${version}";
> +      sha256 = "sha256-VMgycvxkphdpWIib7aZwh588En145RgYlG2Zfi6nnDo=";
> +    };
> +
> +    postPatch = null;
> +  };

I'm unsure if this would be the correct way of including an older version of `amaranth`.

This particular version is [required](https://github.com/greatscottgadgets/cynthion/blob/0.1.7/cynthion/python/pyproject.toml#L45) and there's a [WIP issue to update amaranth in Cynthion](https://github.com/greatscottgadgets/cynthion/issues/39)
