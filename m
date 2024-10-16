From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno_1: drop; deno: fix on `x86_64-darwin`
Date: Wed, 16 Oct 2024 00:42:15 +0000
Message-ID: <347974.rc1802165146@nixpkgs.nixlore.dev>
In-Reply-To: <347974.rc1802162869@nixpkgs.nixlore.dev>
References: <347974@nixpkgs.nixlore.dev> <347974.rc1802162869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347974#discussion_r1802165146
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -207,7 +207,7 @@
>  
>  - `grafana` has been updated to version 11.1. This version doesn't support setting `http_addr` to a hostname anymore, an IP address is expected.
>  
> -- `deno` has been updated to v2 which has breaking changes. Upstream will be abandoning v1 soon but for now you can use `deno_1` if you are yet to migrate (will be removed prior to cutting a final 24.11 release).
> +- `deno` has been updated to v2 which has breaking changes.

Can I mention that they made the dinosaur less cute too
