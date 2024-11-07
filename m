From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.terminaltables3: init at 4.0.0
Date: Thu, 07 Nov 2024 16:31:59 +0000
Message-ID: <353928.rc1832993344@nixpkgs.nixlore.dev>
In-Reply-To: <353928.rc1832967550@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev> <353928.rc1832967550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928#discussion_r1832993344
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-Tj7v4gmqiQBaCjTRUlc5QkVpcp7im15kqN1Rxevat38=";
> +  };
> +
> +  pythonImportsCheck = [ "terminaltables3" ];
> +
> +  # doesn't have any tests
> +  doCheck = false;

A sample:
```
        if left and right:
            expected = left + expected + right
        actual = build_border(outer_widths, "-", left, intersect, right, title=title)
>       assert "".join(actual) == expected
E       AssertionError: assert 'TEST--------' == '\x1b[34mTEST\x1b[0m--------'
E         
E         - TEST--------
E         + TEST--------

```
