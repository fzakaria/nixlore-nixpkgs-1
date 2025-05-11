From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval-aliases: split from eval
Date: Sun, 11 May 2025 09:15:21 +0000
Message-ID: <406113.rc2083462398@nixpkgs.nixlore.dev>
In-Reply-To: <406113.rc2083461970@nixpkgs.nixlore.dev>
References: <406113@nixpkgs.nixlore.dev> <406113.rc2083461970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406113#discussion_r2083462398
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval-aliases.yml b/.github/workflows/eval-aliases.yml
> @@ -0,0 +1,33 @@
> [...]
> +on:
> +  pull_request_target:
> +
> +permissions: {}
> +
> +jobs:
> +  get-merge-commit:
> +    uses: ./.github/workflows/get-merge-commit.yml

I think it might be worth it because we have 4x other workflows that do the same thing.
