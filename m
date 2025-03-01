From: "mateusauler" <mateusauler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fetch brokenPlugins from Wayback Machine
Date: Sat, 01 Mar 2025 17:34:57 +0000
Message-ID: <384668.c2692332063@nixpkgs.nixlore.dev>
In-Reply-To: <384668@nixpkgs.nixlore.dev>
References: <384668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384668#issuecomment-2692332063
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks my config. The hash for the file I get is `sha256-wQO+qmFfBn32F//bs/a5Q/H4Kpc171jKA9EMmeatc6w=`. While the expected one is `sha256-l3qy9ixYsHqZZ9kk1r2fA4GomaJsLaM/T48VaL5ZJr8=`.
Maybe the file was somehow changed in the Wayback Machine?
