From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISSUE_TEMPLATE: Create option for packages without a Hydra build status
Date: Fri, 02 May 2025 19:19:44 +0000
Message-ID: <400751.rc2072050304@nixpkgs.nixlore.dev>
In-Reply-To: <400751.patch.aff0dbec9e05@nixpkgs.nixlore.dev>
References: <400751@nixpkgs.nixlore.dev> <400751.patch.aff0dbec9e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400751#discussion_r2072050304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
> @@ -60,13 +60,15 @@ body:
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-check-2714.svg icon near the package entry, then it most likely means it's a local issue with your system. (Maybe you ran out of space?)
>            You can still open a build failure report, but please say '**No, Hydra cannot reproduce this build failure.**' below.
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-question-2754.svg icon near the package entry, say '**Hydra is currently rebuilding this package.**'
> +        - If Hydra isn't supposed to build the package at all, say '**Hydra doesn’t try to build the package.**'
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-stopsign-1f6d1.svg icon near the package entry, then the build job was stopped manually. If this occurs, please coordinate with the [Infrastructure Team](https://matrix.to/#/#infra:nixos.org), and say '**The last build job was manually cancelled.**'

```suggestion
        - If there's a <img src="https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-stopsign-1f6d1.svg" width="20px" align="top" alt="Red Stop Sign"> icon near the package entry, then the build job was stopped manually. If this occurs, please coordinate with the [Infrastructure Team](https://matrix.to/#/#infra:nixos.org), and say '**The last build job was manually cancelled.**'
        - If Hydra isn't supposed to build the package at all, say '**Hydra doesn’t try to build the package.**'
```
(that's the suggested line swap)
