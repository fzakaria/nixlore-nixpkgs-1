From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.systems.doubles: add aarch64-windows double
Date: Fri, 16 Aug 2024 10:48:21 +0000
Message-ID: <335067.rc1719683826@nixpkgs.nixlore.dev>
In-Reply-To: <335067.r2242452693@nixpkgs.nixlore.dev>
References: <335067@nixpkgs.nixlore.dev> <335067.r2242452693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335067#discussion_r1719683826
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -162,3 +162,6 @@ fc7a83f8b62e90de5679e993d4d49ca014ea013d
>  
>  # darwin.stdenv: format with nixfmt-rfc-style (#333962)
>  93c10ac9e561c6594d3baaeaff2341907390d9b8
> +
> +# windows.*: format with nixfmt (#335067)
> +a54f8ef4175a242a4efce117b645aff8c495b64c

This should be done in a follow-up PR, because the hash may change either on revisions of this PR, or when it is merged.
