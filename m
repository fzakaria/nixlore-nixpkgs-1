From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 13:56:23 +0000
Message-ID: <311069.c2106255326@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2106255326
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Sorry, it was easier to put together an alternative PR, than figure out how to make it through Github's “suggestions” features.

In short, the bug was entirely caused by the broken conditional @OPNA2608 pointed out, and I don't think we need to do anything more complicated around it.

Apologies for the breakage, I forgot to include in the o.g. PR a test for the case where `versionCheck` is unspecified
