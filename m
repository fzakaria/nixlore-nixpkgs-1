From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 27 Oct 2025 08:14:08 +0000
Message-ID: <396451.rc2464755957@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2464336234@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2464336234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2464755957
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -40,6 +40,7 @@ jobs:
>          with:
>            ref: ${{ github.event.pull_request.head.sha }}
>            token: ${{ steps.app-token.outputs.token }}
> +          persist-credentials: false

Arf sorry about that, at least it makes hidden dependency visible.
