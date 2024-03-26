From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: 2023-1.5 -> 2024-1.0
Date: Tue, 26 Mar 2024 21:01:18 +0000
Message-ID: <297188.rc1540107277@nixpkgs.nixlore.dev>
In-Reply-To: <297188.rc1538952706@nixpkgs.nixlore.dev>
References: <297188@nixpkgs.nixlore.dev> <297188.rc1538952706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297188#discussion_r1540107277
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -11,15 +11,15 @@
> [...]
> +  version = "2024-1.0";
>  
>    # https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf
>    # Para outros sistemas operacionais -> Multi
>    src = let
>      year = lib.head (lib.splitVersion version);
>    in fetchzip {
>      url = "https://downloadirpf.receita.fazenda.gov.br/irpf/${year}/irpf/arquivos/IRPF${version}.zip";

AFAIK, there is no mirror for this, and a quick search confirm this (did found only suspicious sites for Android version).
