From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 03:38:20 +0000
Message-ID: <368656.rc1898784345@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524469756@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524469756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898784345
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/backport_request.yml b/.github/ISSUE_TEMPLATE/backport_request.yml
> @@ -0,0 +1,111 @@
> [...]
> +              <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.png">
> +              https://raw.githubusercontent.com/NixOS/nixos-homepage/main/public/logo/nixos-hires.png
> +            </picture>
> +           <https://nixos.org>
> +
> +
> +        > [!CAUTION]
> +        > **Before you begin:** Be advised that backports are subject to the [release suitability guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases). As a rule of thumb, Nixpkgs Stable will almost never recieve breaking changes in the form of major package updates, but minor updates and bugfixes should be backported when possible.

Define "major" and "minor" updates
