From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 07:00:49 +0000
Message-ID: <368656.rc1898853042@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898784479@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898784479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898853042
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/backport_request.yml b/.github/ISSUE_TEMPLATE/backport_request.yml
> @@ -0,0 +1,111 @@
> [...]
> +           <https://nixos.org>
> +
> +
> +        > [!CAUTION]
> +        > **Before you begin:** Be advised that backports are subject to the [release suitability guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases). As a rule of thumb, Nixpkgs Stable will almost never recieve breaking changes in the form of major package updates, but minor updates and bugfixes should be backported when possible.
> +        > Please read the rules above carefully before filing this backport request.
> +
> +        Welcome to Nixpkgs. Please replace the **`Backport to Stable: PACKAGENAME OLDVERSION → NEWVERSION`** template above with the correct package name (As seen in the [NixOS Package Search](https://search.nixos.org/packages)), the current version of the package in Nixpkgs Stable and the current version of the package in Nixpkgs Unstable.

> I think this can be quite confusing as <nixpkgs> can be easily misread as <package>...

Is the main reason why I kept the UPPERCASE variables. Angle brackets also introduce the confusion of "should I *also* replace the angle brackets?"
