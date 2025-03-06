From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Thu, 06 Mar 2025 10:37:13 +0000
Message-ID: <384972.rc1983113761@nixpkgs.nixlore.dev>
In-Reply-To: <384972.rc1979228136@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev> <384972.rc1979228136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#discussion_r1983113761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -4,6 +4,13 @@
> 
> +- `services.rippled` has been removed, as `rippled` was broken and had not been updated since 2022.
> +
> +- `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
> +
> +- `squid` has been updated to version 7, this release includes multiple breaking changes, like ESI.

Included in latest rebase
