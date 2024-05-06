From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Mon, 06 May 2024 10:23:46 +0000
Message-ID: <297294.rc1590812627@nixpkgs.nixlore.dev>
In-Reply-To: <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1590812627
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada-url/package.nix b/pkgs/by-name/ad/ada-url/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_BENCHMARK=${googlebenchmark}"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ cxxopts ];
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
