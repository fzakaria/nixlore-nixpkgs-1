From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: darwin-fix
Date: Wed, 28 Aug 2024 22:19:35 +0000
Message-ID: <338033.c2316342258@nixpkgs.nixlore.dev>
In-Reply-To: <338033@nixpkgs.nixlore.dev>
References: <338033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338033#issuecomment-2316342258
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled your PR into my branch with an additional fix for the package (disabling some failing tests for darwin), and I can confirm that this works in my environment. (The branch for your reference: https://github.com/booxter/nixpkgs/tree/fix-kitty-and-darwin-tests)
