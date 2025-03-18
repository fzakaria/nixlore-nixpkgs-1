From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Tue, 18 Mar 2025 22:22:27 +0000
Message-ID: <391087.rc2002109391@nixpkgs.nixlore.dev>
In-Reply-To: <391087.rc2002089304@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.rc2002089304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002109391
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
> @@ -0,0 +1,41 @@
> +name: Check that files are sorted
> +
> +on:
> +  pull_request_target:
> +    types: [opened, synchronize, reopened, edited]

This is based on .github/workflows/check-nix-format.yml, I just copied that over. I'm fine with removing it, but I thought there might be a reason for it to be on that workflow, and the same reason might as well apply to other formatting jobs.
