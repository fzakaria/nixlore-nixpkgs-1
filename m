From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.postgrest: 12.0.3 -> 12.2.7; fix static build
Date: Mon, 10 Feb 2025 14:17:51 +0000
Message-ID: <380422.c2648127220@nixpkgs.nixlore.dev>
In-Reply-To: <380422@nixpkgs.nixlore.dev>
References: <380422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380422#issuecomment-2648127220
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I've accidentally created a merge conflict, I've manually cherry-picked all commits here onto haskell-updates.

I've also modified f8544ff57edafee9197f82ef25742943ba7744c8 to use the `self` fix point for resolving the versioned attribute. That way, potential overrides to the versioned attribute in the same overlay won't be ignored (i.e. it's best practice to use `self` for overrides that are essentially aliasing/renaming).
