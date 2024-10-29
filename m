From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Tue, 29 Oct 2024 22:21:15 +0000
Message-ID: <351744.rc1821600106@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1821600106
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,49 @@ to the team without an approval by at least one existing member.
> [...]
> +
> +When merging pull requests, care must be taken to reduce impact to the `master`
> +branch. If a commit breaks evaluation, it will affect Ofborg evaluation results
> +in other pull requests and block Hydra CI, thus introducing chaos to our
> +workflow.
> +
> +One approach to avoid merging such problematic changes is to wait for
> +successful Ofborg evaluation. Additionally, using tools like `nixpkgs-review`

Just thought about it, could/should we change \`nixpkgs-review\` to \[nixpkgs-review\]\(https:\/\/github.com/Mic92/nixpkgs-review)?
