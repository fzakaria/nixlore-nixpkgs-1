From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Wed, 19 Jun 2024 21:17:53 +0000
Message-ID: <313497.c2179467646@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2179467646
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis:
> I've added flake support in this commit https://github.com/azuwis/nixpkgs/commit/1bd0fb37624cc63976e8421a7d2102807f15b366, feel free to merge it into this PR.

I appreciate covering flake support and think it's something that would be nice to have, but I think I agree with @eclairevoyant to first focus this PR on essentially parity with the existing C++ version.. that said, after that it'd be nice to add such support.

---

Apart from that, I got a bit distracted by other things around me, but i should be able to get back to this PR now. I appreciate all the feedback and I'll try to incorporate them into this PR soon.

I didn't do thorough tests of running my tool on every possible option subtree, but @philiptaron poked me on Matrix as well with some feedback taking that kind of route, hence also the linked PRs opened referencing this one. Appreciate this as well!
