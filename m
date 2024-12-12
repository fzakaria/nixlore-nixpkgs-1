From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.octave-kernel: init at 0.36.0
Date: Thu, 12 Dec 2024 06:01:01 +0000
Message-ID: <364327.rc1881431303@nixpkgs.nixlore.dev>
In-Reply-To: <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
References: <364327@nixpkgs.nixlore.dev> <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364327#discussion_r1881431303
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/octave-kernel/default.nix b/pkgs/development/python-modules/octave-kernel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      pytest
> +      nbconvert
> +    ];
> +  };
> +
> +  passthru = {
> +    dependency-groups = { };
> +  };

```suggestion
```
Pretty sure we don't need this
