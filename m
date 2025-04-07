From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 18:20:17 +0000
Message-ID: <396451.rc2031770918@nixpkgs.nixlore.dev>
In-Reply-To: <396451.patch.1a9867167dd7@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.patch.1a9867167dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2031770918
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

(not blocking)

I only checked one of them, but we should be able to replace those with step outputs instead, right? I think that would be better than ignoring them.
