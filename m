From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 06:59:43 +0000
Message-ID: <330567.rc1894813510@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1861306881@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1861306881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894813510
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -68,6 +68,9 @@ jobs:
>      strategy:
>        matrix:
>          system: ${{ fromJSON(needs.attrs.outputs.systems) }}
> +        subpackages:
> +          - null
> +          - pkgsLLVM

I've dropped this change
