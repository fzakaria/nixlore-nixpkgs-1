From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Tue, 01 Apr 2025 20:56:16 +0000
Message-ID: <394610.c2770665533@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2770665533
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rewritten it in python. Turns out that with `python3Minimal` the bootstrap changes were minimal. I'm still rebuilding my system with this hook, but more than half of my packages have built already so I think that it's safe to say that the hook itself works.
