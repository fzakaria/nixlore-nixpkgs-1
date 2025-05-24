From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add separate Nixpkgs release notes
Date: Sat, 24 May 2025 00:25:16 +0000
Message-ID: <393738.rc2105545829@nixpkgs.nixlore.dev>
In-Reply-To: <393738.patch.3aeabaa104a5@nixpkgs.nixlore.dev>
References: <393738@nixpkgs.nixlore.dev> <393738.patch.3aeabaa104a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393738#discussion_r2105545829
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -59,11 +84,234 @@
> [...]
> +- For matrix homeserver Synapse we are now following the upstream recommendation to enable jemalloc as the memory allocator by default.
> +
> +- In `dovecot` package removed hard coding path to module directory.
> 
> -- `titaniumenv`, `titanium`, and `titanium-alloy` have been removed due to lack of maintenance in Nixpkgs.
> +- `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
> 
>  ### NexusMods.App upgraded {#sec-nixpkgs-release-25.05-incompatibilities-nexusmods-app-upgraded}

This inadvertently moved the nexusmods-app entry out of "Backward Incompatibilities" and into "Other Notable Changes"

EDIT: I'll address this as part of #409206
