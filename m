From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Mon, 28 Oct 2024 11:23:46 +0000
Message-ID: <326778.rc1818890364@nixpkgs.nixlore.dev>
In-Reply-To: <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1818890364
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      systems applications. Most of the functions you will ever need are
> +      already built in. This includes networking functions, support for
> +      distributed and multicore processing, and Bayesian statistics.
> +    '';
> +    homepage = "https://www.newlisp.org/";
> +    downloadPage = "https://www.newlisp.org/downloads/";
> +    changelog = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}/doc/CHANGES";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

see https://salsa.debian.org/debian/newlisp/-/blob/dcf35d3b53ce5ad5a6c1177af6f49c93de44c1f5/newlisp.h#L8
