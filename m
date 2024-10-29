From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Tue, 29 Oct 2024 22:22:19 +0000
Message-ID: <351744.rc1821600809@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1821600809
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,49 @@ to the team without an approval by at least one existing member.
> [...]
> +can help spot issues early, before Ofborg finishes evaluation.
> +
> +## Breaking changes
> +
> +In general breaking changes to `master` and `staging` branches are permitted.
> +Though restrictions might apply towards the end of a NixOS release cycle, due
> +to our feature freeze mechanism. This is to avoid large-scale breakages shortly
> +before and during a Zero Hydra Failures (ZHF) campaign. These restrictions also

should we explain what "ZHF" is, or is that too out of scope? Maybe instead we could link to somewhere that mentions ZHF?
