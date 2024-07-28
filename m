From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre_minimal: convert `passthru.tests` to an attribute set and fix pre/post hook running
Date: Sun, 28 Jul 2024 23:40:22 +0000
Message-ID: <299046.rc1694360564@nixpkgs.nixlore.dev>
In-Reply-To: <299046.rc1694358805@nixpkgs.nixlore.dev>
References: <299046@nixpkgs.nixlore.dev> <299046.rc1694358805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299046#discussion_r1694360564
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -54,6 +54,8 @@
>  
>  - `buildbot` was updated to 4.0, the AngularJS frontend has been replaced by a React frontend, see the [upstream release notes](https://docs.buildbot.net/current/manual/upgrading/4.0-upgrade.html).
>  
> +- `jre_minimal.tests` is now an attribute set of package tests instead of a list, making it easier to access individual test cases. This change does not affect the CI, since `nix-build jre_minimal.tests` still works.

I had thought it would be considered breaking.
