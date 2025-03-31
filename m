From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Mon, 31 Mar 2025 09:39:37 +0000
Message-ID: <316668.c2765699439@nixpkgs.nixlore.dev>
In-Reply-To: <316668@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#issuecomment-2765699439
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @AndersonTorres specifically, since your review requested changes that were since resolved, IMHO.

Also, somewhat relatedly, https://github.com/NixOS/nixpkgs/pull/391322 is a follow-up to https://github.com/NixOS/nixpkgs/commit/66209649883659e071b686d348de491774f57f23 which changed the version without changing the hash, which would not have happened if @mweinelt used this PR with `fetchedSourceNameDefault = "versioned"` set. :]

Such errors, how frequent are they? :thinking:

Just saying.
