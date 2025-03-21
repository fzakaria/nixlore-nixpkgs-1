From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Fri, 21 Mar 2025 19:24:16 +0000
Message-ID: <391928.rc2008205036@nixpkgs.nixlore.dev>
In-Reply-To: <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
References: <391928@nixpkgs.nixlore.dev> <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928#discussion_r2008205036
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -34,7 +42,15 @@ jobs:
>          with:
>            # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
>            name: nixpkgs-ci
> -          authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
> +          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"

Seems like this change was automatically from my in-built zed-editor formatter. (would it hurt include it? :))
