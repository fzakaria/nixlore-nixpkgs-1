From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Tue, 08 Apr 2025 07:14:18 +0000
Message-ID: <396451.rc2032541833@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2031770918@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2031770918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2032541833
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -0,0 +1,46 @@
> [...]
> +  # https://woodruffw.github.io/zizmor/audits/#github-env
> +  github-env:
> +    ignore:
> +      - check-nixf-tidy.yml:23
> +      - check-nixf-tidy.yml:31
> +      - keep-sorted.yml:25
> +      - nix-parse-v2.yml:21
> +      - nixpkgs-vet.yml:42

We are using step outputs in some places. Example:

https://github.com/NixOS/nixpkgs/blob/b2b0718004cc9a5bca610326de0a82e6ea75920b/.github/workflows/eval.yml#L205
