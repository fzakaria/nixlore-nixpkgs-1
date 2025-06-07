From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Sat, 07 Jun 2025 22:56:52 +0000
Message-ID: <412528.rc2134202226@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2134187002@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2134187002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2134202226
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -523,6 +523,9 @@
>  
>  - In `dovecot` package removed hard coding path to module directory.
>  
> +- `python3Packages.chromadb` has been bumped to > 1.0.0. `python3Packages.chromadb_0` contains the latest

@killrdy It's been sitting on the old version for a long time, so I thought so. Happy to remove this if you disagree (namely, it could remain on unstable only.)
