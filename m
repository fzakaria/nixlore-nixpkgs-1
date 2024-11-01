From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Fri, 01 Nov 2024 11:27:44 +0000
Message-ID: <351744.rc1825719259@nixpkgs.nixlore.dev>
In-Reply-To: <351744.rc1821600809@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.rc1821600809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1825719259
X-GitHub-Login: Scrumplex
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

I think it's usually explained in the release schedule/ZHF issue and as that is a moving target I think it's okay to not link to anything here
