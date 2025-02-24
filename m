From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add script to sweep for unused overrides
Date: Mon, 24 Feb 2025 18:20:21 +0000
Message-ID: <384591.c2679297222@nixpkgs.nixlore.dev>
In-Reply-To: <384591@nixpkgs.nixlore.dev>
References: <384591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384591#issuecomment-2679297222
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fancy, I assume you use something like this regularly?

Well it's a much better approach than my old "let's look at old enough overrides and see if they can be cleaned up".

I also just recently realised this could probably be re-purposed for `doCheck` on non-haskell packages
