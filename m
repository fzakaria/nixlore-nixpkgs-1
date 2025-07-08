From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymatgen: disable test that crashes on Darwin
Date: Tue, 08 Jul 2025 06:56:43 +0000
Message-ID: <422968.r2996233828@nixpkgs.nixlore.dev>
In-Reply-To: <422968@nixpkgs.nixlore.dev>
References: <422968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422968#pullrequestreview-2996233828
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm so sorry @sarahec , ok I got it sorted now. I tested your branch out. The tests fail on x86_64-darwin with the commit before your patch. The tests succeed with your commit applied.

When I said "I see the same issue", I meant that I got the same exact test failure that you did, with the sandbox enabled.

Your fix works for me. 👍

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
