From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-23.11] firefox-unwrapped: 125.0.3 -> 126.0
Date: Tue, 14 May 2024 14:27:02 +0000
Message-ID: <311588.c2110391355@nixpkgs.nixlore.dev>
In-Reply-To: <311588@nixpkgs.nixlore.dev>
References: <311588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311588#issuecomment-2110391355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Check cherry-picks / check (pull_request_target) Failing after 1m 

I love this CI action. :heart_hands: 

I mangled dump_syms to use `rustPackages_1_76 in the 2.3.0 bump.
