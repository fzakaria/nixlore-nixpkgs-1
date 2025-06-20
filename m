From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Fri, 20 Jun 2025 10:45:17 +0000
Message-ID: <412528.rc2158657573@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2134187002@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2134187002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2158657573
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -523,6 +523,9 @@
>  
>  - In `dovecot` package removed hard coding path to module directory.
>  
> +- `python3Packages.chromadb` has been bumped to > 1.0.0. `python3Packages.chromadb_0` contains the latest

> 25.05 has already been released, modifying release notes after release seems strange

It is standard practice to modify the release notes when backporting changes that'd need release notes.

Always worth considering whether a change that needs release notes _should_ be backported, though.
