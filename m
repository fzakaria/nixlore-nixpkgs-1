From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter: fix failing test
Date: Wed, 01 Jan 2025 12:28:36 +0000
Message-ID: <369669.c2566988521@nixpkgs.nixlore.dev>
In-Reply-To: <369669@nixpkgs.nixlore.dev>
References: <369669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369669#issuecomment-2566988521
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the harlequin package is currently broken on master as it's not compatible with the version of `textual` present on master. https://github.com/NixOS/nixpkgs/pull/365766

Fixing the build of tree-sitter and textual will help though. As since they broke that MR started to fail too.
