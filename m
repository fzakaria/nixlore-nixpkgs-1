From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Fri, 05 Jul 2024 02:41:15 +0000
Message-ID: <324637.rc1666173477@nixpkgs.nixlore.dev>
In-Reply-To: <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1666173477
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      "tracing-tree-0.2.0" = "sha256-/JNeAKjAXmKPh0et8958yS7joORDbid9dhFB0VUAhZc=";
> +    };
> +  };
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An Extensible and Snappy Waveform Viewer";

```suggestion
    description = "Extensible and Snappy Waveform Viewer";
```
from the [contributing guidelines](https://github.com/NixOS/nixpkgs/tree/665394853091a08d679eb0c166900cb4f57a5bf5/pkgs#meta-attributes)

> - meta.description must:
>   - Be short, just one sentence.
>   - Be capitalized.
>   - ***Not start with the definite or an indefinite article.***
