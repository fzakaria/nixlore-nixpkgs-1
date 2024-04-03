From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Wed, 03 Apr 2024 08:07:06 +0000
Message-ID: <296461.rc1549180365@nixpkgs.nixlore.dev>
In-Reply-To: <296461@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1549180365
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -362,6 +362,11 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - The `crystal` package has been updated to 1.11.x, which has some breaking changes.
>    Refer to crystal's changelog for more information. ([v1.10](https://github.com/crystal-lang/crystal/blob/master/CHANGELOG.md#1100-2023-10-09), [v1.11](https://github.com/crystal-lang/crystal/blob/master/CHANGELOG.md#1110-2024-01-08))
>  
> +- The `conda` package has been updated to 24.1.2. This package no longer relies on entering a shell to install miniconda. Running `conda init` is still required.

```suggestion
- The `conda` package has been updated to 24.1.2 and is now built from source. This package no longer relies on entering a shell to install miniconda. Running `conda init` is still required.
```
