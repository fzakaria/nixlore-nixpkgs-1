From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel-rust: init at 9.2.2
Date: Sun, 18 Feb 2024 10:01:55 +0000
Message-ID: <289652.c1951062848@nixpkgs.nixlore.dev>
In-Reply-To: <289652@nixpkgs.nixlore.dev>
References: <289652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289652#issuecomment-1951062848
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure whether hijacking the name is a good idea. Judging from a quick look at the new readme of wstunnel, the command line options are partially compatible (for instance -L remains the same), so scripts using wstunnel might break in unexpected ways a while after the update. IMO the best approach to this situation would be to first merge this PR, and then remove the old package and rewire the wstunnel module to the new version in a separate PR.

yes, sorry, hijacking is actually is a terrible idea from nixpkgs point of view, but from external point of view, both arch and void are somehow using wstunnel, either they never had haskell implementation or they reused the name

EDIT: from repology's point it looks like nixpkgs is using same package, maybe we shouldn't name nixpkgs haskell package "wstunnel"
