From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: 2023-1.5 -> 2024-1.0
Date: Tue, 26 Mar 2024 10:22:15 +0000
Message-ID: <297188.rc1538952706@nixpkgs.nixlore.dev>
In-Reply-To: <297188.patch.f4150df9b44d@nixpkgs.nixlore.dev>
References: <297188@nixpkgs.nixlore.dev> <297188.patch.f4150df9b44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297188#discussion_r1538952706
X-GitHub-Login: tomfitzhenry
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

`downloadirpf.receita.fazenda.gov.br` is currently down: https://downforeveryoneorjustme.com/

Is there a more reliable host for this?
