From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates
Date: Thu, 01 May 2025 09:56:50 +0000
Message-ID: <402304.rc2070112186@nixpkgs.nixlore.dev>
In-Reply-To: <402304.rc2068563880@nixpkgs.nixlore.dev>
References: <402304@nixpkgs.nixlore.dev> <402304.rc2068563880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402304#discussion_r2070112186
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -7,6 +7,35 @@
> [...]
>          - ci/**/*.*
> +  - all:
> +    - head-branch:
> +      # r-ryantm's branches have this prefix.
> +      - ^auto-update/
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        # Browser updates should always be backported.

Added the 3 you mentioned.

> I'm pretty sure we are still missing some...

Yeah, for sure. But we can add them later once we run across them. This should already improve the situation.
