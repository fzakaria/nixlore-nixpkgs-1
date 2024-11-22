From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.monai-label: init at 0.8.4
Date: Fri, 22 Nov 2024 09:53:29 +0000
Message-ID: <352534.rc1853648557@nixpkgs.nixlore.dev>
In-Reply-To: <352534.patch.818961e9747b@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev> <352534.patch.818961e9747b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534#discussion_r1853648557
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timeloop/default.nix b/pkgs/development/python-modules/timeloop/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "timeloop" ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "An elegant periodic task executor";

```suggestion
    description = "Elegant periodic task executor";
```
