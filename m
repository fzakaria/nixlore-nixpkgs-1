From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval-aliases: split from eval
Date: Sun, 11 May 2025 09:18:19 +0000
Message-ID: <406113.rc2083462968@nixpkgs.nixlore.dev>
In-Reply-To: <406113.rc2083461970@nixpkgs.nixlore.dev>
References: <406113@nixpkgs.nixlore.dev> <406113.rc2083461970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406113#discussion_r2083462968
X-GitHub-Login: wolfgangwalther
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

Yeah, I thought about this too a while ago, but I think there was a problem with that, which required it to run as a separate job. Can't remember what exactly anymore, though. @infinisil do you remember?
