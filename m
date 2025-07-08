From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Tue, 08 Jul 2025 23:35:03 +0000
Message-ID: <419739.rc2193625374@nixpkgs.nixlore.dev>
In-Reply-To: <419739.rc2184736026@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.rc2184736026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2193625374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfquery/default.nix b/pkgs/development/python-modules/pdfquery/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pdfminer-six
> +    pyquery
> +    roman
> +
> +    # Not explicitly listed in setup.py; found through trial and error
> +    six
> +  ];
> +

Then explicitly add that in a comment:
```nix
# No runnable tests
doCheck = false;
```
