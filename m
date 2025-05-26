From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Mon, 26 May 2025 16:36:37 +0000
Message-ID: <411160.rc2107638458@nixpkgs.nixlore.dev>
In-Reply-To: <411160.patch.837002420384@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.patch.837002420384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2107638458
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -279,7 +280,7 @@ jobs:
>            permission-pull-requests: write
>  
>        - name: Requesting maintainer reviews
> -        if: ${{ steps.app-token.outputs.token && github.repository_owner == 'NixOS' }}
> +        if: ${{ steps.app-token.outputs.token }}

I think you meant to keep this?
