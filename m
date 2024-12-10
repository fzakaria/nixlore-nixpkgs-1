From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config-store: init at 1.0.0
Date: Tue, 10 Dec 2024 05:56:11 +0000
Message-ID: <363701.rc1877390153@nixpkgs.nixlore.dev>
In-Reply-To: <363701.patch.dfdeb3f86c4c@nixpkgs.nixlore.dev>
References: <363701@nixpkgs.nixlore.dev> <363701.patch.dfdeb3f86c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363701#discussion_r1877390153
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/config-store/package.nix b/pkgs/by-name/co/config-store/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-dmFIB9tVI5/hnI+VKeawFzKi6UJrRis0tpeQE5a5dGU=";
> +  };
> +
> +  cargoHash = "sha256-tEhk6vDan5uaP1vvKanB+juKsGJndrJPP67kudds24s=";
> +
> +  meta = {
> +    description = "A simple key-value store designed to be used from shell scripts written in rust";

```suggestion
    description = "Simple key-value store designed to be used from shell scripts written in Rust";
```

From the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description):

> The general requirements of a description are:
> - [ ... ]
> - Not start with definite (“The”) or indefinite (“A”/“An”) article.
