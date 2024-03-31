From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Reformat all nix blocks in markdown files
Date: Sun, 31 Mar 2024 04:19:40 +0000
Message-ID: <299694.rc1545539571@nixpkgs.nixlore.dev>
In-Reply-To: <299694.patch.d27d2241822d@nixpkgs.nixlore.dev>
References: <299694@nixpkgs.nixlore.dev> <299694.patch.d27d2241822d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299694#discussion_r1545539571
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format_nix_in_markdown.py b/maintainers/scripts/format_nix_in_markdown.py

I have comments to make here, but would prefer merging all the reformat work separately so it doesn't get stale. What do you think of moving this script into its own PR so we can iterate on it a little bit?
