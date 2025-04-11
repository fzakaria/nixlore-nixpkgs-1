From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: rev -> tag
Date: Fri, 11 Apr 2025 03:54:34 +0000
Message-ID: <397676.c2795771464@nixpkgs.nixlore.dev>
In-Reply-To: <397676@nixpkgs.nixlore.dev>
References: <397676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397676#issuecomment-2795771464
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please avoid making separate PRs for things that can be fixed in [treewides](https://github.com/NixOS/nixpkgs/pull/396749). Light refactoring when updating a package is acceptable, however.

I tried the treewide... https://github.com/NixOS/nixpkgs/pull/396749 but was reverted.

IMO, I don't have a strong opinion on this kind of PR, especially when it does not cause rebuilds.
