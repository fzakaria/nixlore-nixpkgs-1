From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: improve readability of meta using "with lib;"
Date: Tue, 14 Jan 2025 16:04:56 +0000
Message-ID: <373548.c2590355018@nixpkgs.nixlore.dev>
In-Reply-To: <373548@nixpkgs.nixlore.dev>
References: <373548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373548#issuecomment-2590355018
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No intent to go against a consensus of writing `meta` without `with lib;`. This is why there is also https://github.com/NixOS/nixpkgs/pull/373573. Personally, I don't care which route to take. Just thinking that it doesn't make sense to say we don't want that pattern, while keeping more than 20.000 occurrences of it in the codebase. Making the codebase more uniform reduces the probability of contributors taking an existing (read: having been positively reviewed at some point) package as a basis for their own package, and having reviewers complain about a pattern they just took from the existing package.
