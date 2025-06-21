From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:32:05 +0000
Message-ID: <413892.c2993557608@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993557608
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got it. You want it to work for test files too, and for that we need #403839. So we'd have the following relations:
>
> module file <-> test (this PR)
> test <-> test files (#403839)

OK, cool. If that works, I'm happy.

> Alternatively, you could sidestep the module system and make everything directory-based with CODEOWNERS.

Yeah - I have different ideas for codeowners. I ideally want less of them, not more. `meta.maintainers` is nice, because it's defined *in* the package/module. And NixOS modules and their tests are nicely isolated in principle, so maintainers should work well there.
