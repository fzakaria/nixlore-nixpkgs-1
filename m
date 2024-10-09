From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Wed, 09 Oct 2024 23:46:20 +0000
Message-ID: <347610.c2403629782@nixpkgs.nixlore.dev>
In-Reply-To: <347610@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610#issuecomment-2403629782
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect we might not get warnings if you set it in .gitattributes, but I can’t say for sure.

Whoa, that actually [does work](https://github.com/tweag/nixpkgs/blob/codeowners-switch/ci/OWNERS), very nice! I also verified it in [another repo](https://github.com/Infinisil-s-Test-Organization/test/blob/main/foo/OWNERS) because I couldn't believe it at first, but it really does work!
