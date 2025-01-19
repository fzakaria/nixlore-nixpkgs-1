From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Sun, 19 Jan 2025 13:17:51 +0000
Message-ID: <375043.rc1921552256@nixpkgs.nixlore.dev>
In-Reply-To: <375043.rc1921548669@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev> <375043.rc1921548669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#discussion_r1921552256
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix

Ah, I didn't look into the module code, since I require `speechd` merely as a dependency of another package.

Not quite sure how to switch to socket activation here as requested by the comment. I'll have to take a look at the `speechd` docs first (will probably take a bit until I get to it).
