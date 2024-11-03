From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Sun, 03 Nov 2024 09:56:03 +0000
Message-ID: <352579.r2411816219@nixpkgs.nixlore.dev>
In-Reply-To: <352579@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#pullrequestreview-2411816219
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Anyway, patch from https://github.com/andreaskoch/allmark/pull/37/files should be too big. It remove vendor in this patch.

`includes = [ ... ];` results in only part of the patch being put in the nix store.

Generally, I ask myself why would someone use such outdated software, is there no up to date and maintained fork, and what about security/ CVEs?

Regardless, not my decision ;)
