From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Mon, 15 Jan 2024 09:10:43 +0000
Message-ID: <276050.r1821226525@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#pullrequestreview-1821226525
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is looking pretty good now! Just a minor nitpick about the ordering in `all-packages.nix`.

Tested building on x86_64-linux for Linux and Web, Android is still broken (#260278), but that can be fixed in a later PR.
