From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] base91: init at 0.1.0
Date: Fri, 23 May 2025 14:20:56 +0000
Message-ID: <409224.rc2104704282@nixpkgs.nixlore.dev>
In-Reply-To: <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev> <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224#discussion_r2104704282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "douzebis";
> +    repo = "base91";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-Lx569OtNU0z884763FSByH0yXIq6GzeXyp5NVvMejco="; # update as needed
> +  };
> +
> +  makeFlags = [
> +    "CC=gcc"

```suggestion
    "CC=cc"
```

`cc` is an alias both `clang` and `gcc` use.
