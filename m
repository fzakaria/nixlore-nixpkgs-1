From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ISSUE_TEMPLATE: Create option for packages without a Hydra build status
Date: Sun, 20 Apr 2025 01:40:57 +0000
Message-ID: <400125.rc2051613902@nixpkgs.nixlore.dev>
In-Reply-To: <400125.rc2051557825@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev> <400125.rc2051557825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125#discussion_r2051613902
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
> @@ -60,13 +60,15 @@ body:
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-check-2714.svg icon near the package entry, then it most likely means it's a local issue with your system. (Maybe you ran out of space?)
>            You can still open a build failure report, but please say '**No, Hydra cannot reproduce this build failure.**' below.
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-question-2754.svg icon near the package entry, say '**Hydra is currently rebuilding this package.**'
> +        - If you are using a system with i686 (32 bits x86) architecture, e.g, Pentium II, III, and some early Pentium 4, say '**Hydra doesn’t try to build the package.**'

```suggestion
        - If hydra isn't supposed to build the package at all, say '**Hydra doesn’t try to build the package.**'
```
