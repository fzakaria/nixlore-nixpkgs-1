From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate failing PR check (check-by-name)
Date: Mon, 19 Feb 2024 19:56:35 +0000
Message-ID: <289649.c1953086529@nixpkgs.nixlore.dev>
In-Reply-To: <289649@nixpkgs.nixlore.dev>
References: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649#issuecomment-1953086529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/289751

In this case it wasn't a ratchet check (relative) failure, but rather an absolute failure, the PR shouldn't have been merged at all.
