From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: fix darwin build
Date: Thu, 15 Aug 2024 12:57:58 +0000
Message-ID: <334827.rc1718368830@nixpkgs.nixlore.dev>
In-Reply-To: <334827@nixpkgs.nixlore.dev>
References: <334827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334827#discussion_r1718368830
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -162,3 +162,6 @@ fc7a83f8b62e90de5679e993d4d49ca014ea013d
>  
>  # darwin.stdenv: format with nixfmt-rfc-style (#333962)
>  93c10ac9e561c6594d3baaeaff2341907390d9b8
> +
> +# jnv: format with nixfmt-rfc-style (#334827)

Not sure if we should append each package reformat here and not just mass-formattings.
