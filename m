From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP]: turn eval and nixpkgs-vet into reusable workflow
Date: Fri, 06 Dec 2024 15:59:55 +0000
Message-ID: <362471.rc1873565432@nixpkgs.nixlore.dev>
In-Reply-To: <362471.patch.7fdb7ed7f733@nixpkgs.nixlore.dev>
References: <362471@nixpkgs.nixlore.dev> <362471.patch.7fdb7ed7f733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362471#discussion_r1873565432
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/ci-main.yml b/.github/workflows/ci-main.yml
> @@ -0,0 +1,37 @@
> [...]
> +          startsWith(github.ref, 'refs/heads/master') ||
> +          startsWith(github.ref, 'refs/heads/staging') ||
> +          startsWith(github.ref, 'refs/heads/release-') ||
> +          startsWith(github.ref, 'refs/heads/staging-') ||
> +          github.ref == 'refs/heads/haskell-updates' ||
> +          github.ref == 'refs/heads/python-updates'
> +        )
> +      )

This is really ugly. Humm, and eval seems to get skipped?
