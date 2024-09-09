From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Mon, 09 Sep 2024 14:26:32 +0000
Message-ID: <327136.c2338275284@nixpkgs.nixlore.dev>
In-Reply-To: <327136@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#issuecomment-2338275284
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5k+ rebuilds implies staging as the target branch, yes.
Rebasing again shouldn't be necessary unless there's merge conflicts or some change that you really want to pull in for, say, testing reasons.

PS the comment you're looking for might've been https://github.com/NixOS/nixpkgs/pull/327136#issuecomment-2307561384
