From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Wed, 27 Nov 2024 22:36:32 +0000
Message-ID: <330567.rc1861311115@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1861306881@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1861306881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1861311115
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

My idea was that it would only do the top-level in 1 job and pkgsLLVM in another.
