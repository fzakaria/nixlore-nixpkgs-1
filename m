From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Sun, 11 Aug 2024 02:29:21 +0000
Message-ID: <332726.rc1712878953@nixpkgs.nixlore.dev>
In-Reply-To: <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1712878953
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    sed -i '/setup_requires=\[/,/\],/d' setup.py
> +  '';
> +
> +  build-system = [ setuptools ];
> +  nativeBuildInputs = [ wheel ];

```suggestion
```
I think we don't need this.
Besides this, lgtm.
