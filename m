From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2.1
Date: Sun, 17 Nov 2024 16:30:07 +0000
Message-ID: <302861.rc1845517659@nixpkgs.nixlore.dev>
In-Reply-To: <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
References: <302861@nixpkgs.nixlore.dev> <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302861#discussion_r1845517659
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  # provide backward compatible PointerHolder, suppress deprecation warnings
> +  env.NIX_CFLAGS_COMPILE = "-DPOINTERHOLDER_TRANSITION=0";
> +
> +  meta = {
> +    homepage = "https://mj.ucw.cz/sw/paperjam/";
> +    description = "A program for transforming PDF files";

```suggestion
    description = "Program for transforming PDF files";
```
