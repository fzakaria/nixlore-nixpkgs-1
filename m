From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Tue, 29 Oct 2024 11:15:36 +0000
Message-ID: <351744.rc1820602318@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1820602318
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,39 @@ to the team without an approval by at least one existing member.
> [...]
> +
> +## Breaking changes
> +
> +In general breaking changes to `master` and `staging` branches are permitted.
> +Though restrictions might apply towards the end of a NixOS release cycle. This
> +is to avoid large-scale breakages shortly before or during a Zero Hydra
> +Failures (ZHF) campaign. These restrictions also intend to decrease the
> +likelihood of a delayed NixOS release.

```suggestion
In general breaking changes to `master` and `staging` branches are permitted.
Though restrictions might apply towards the end of a NixOS release cycle, due to
our feature freeze mechanism.
This is to avoid large-scale breakages shortly before and during a Zero Hydra
Failures (ZHF) campaign. These restrictions also intend to decrease the
likelihood of a delayed NixOS release. The feature freeze period is documented
in the announcement of each release schedule.
```
