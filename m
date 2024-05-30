From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.9.1 -> 4.10
Date: Thu, 30 May 2024 12:03:06 +0000
Message-ID: <315714.rc1620578918@nixpkgs.nixlore.dev>
In-Reply-To: <315714.patch.d148e5a6dad2@nixpkgs.nixlore.dev>
References: <315714@nixpkgs.nixlore.dev> <315714.patch.d148e5a6dad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315714#discussion_r1620578918
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
> @@ -1,30 +1,37 @@
> [...]
> +  fetchFromGitHub,
> +  substituteAll,
> +  binutils,
> +  asciidoctor,
> +  cmake,
> +  doctest,
> +  fmt,
> +  perl,

```suggestion
  fmt,
  hiredis,
  perl,
```
