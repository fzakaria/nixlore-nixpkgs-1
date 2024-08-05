From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Mon, 05 Aug 2024 17:24:12 +0000
Message-ID: <302495.rc1704427872@nixpkgs.nixlore.dev>
In-Reply-To: <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev> <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1704427872
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ fontconfig freetype libxcb ];
> +
> +  meta = with lib; {
> +    description = "A CLI/Lib to take amazing screenshot of code";

According to the [recommendations for meta attributes]( https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) description should not start with an article and avoid subjective language, hence I propose to use the following shortened description from the projects readme:
```suggestion
    description = "Libraries and tools for building screenshots in a high-performance image format";
```
