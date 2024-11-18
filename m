From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] add eval action
Date: Mon, 18 Nov 2024 08:23:59 +0000
Message-ID: <352808.rc1846070201@nixpkgs.nixlore.dev>
In-Reply-To: <352808.rc1846046615@nixpkgs.nixlore.dev>
References: <352808@nixpkgs.nixlore.dev> <352808.rc1846046615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352808#discussion_r1846070201
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,88 @@
> [...]
> +    strategy:
> +      matrix:
> +        system: [x86_64-linux, aarch64-linux, aarch64-darwin, x86_64-darwin]
> +    steps:
> +      - name: Set up Git
> +        run: |
> +          git config --global user.email "github-actions[bot]@users.noreply.github.com"
> +          git config --global user.name "GitHub Actions"

It is "global" for the GH action run. So it doesn't really matter, I think
