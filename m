From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 10:15:56 +0000
Message-ID: <316431.rc1654537318@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1654537318
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      categories = [ "Education" ];
> +    })
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  # Tests need a DISPLAY
> +  doCheck = false;

```suggestion
```

What was the original reason behind adding `doCheck = false`?
`doCheck` is false by default if you use `mkDerivation`, and there are no tests to be run anyway...
