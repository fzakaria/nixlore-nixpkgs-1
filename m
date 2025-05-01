From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: 0.15.0 -> 0.16.7
Date: Thu, 01 May 2025 20:13:21 +0000
Message-ID: <398980.r2810628632@nixpkgs.nixlore.dev>
In-Reply-To: <398980@nixpkgs.nixlore.dev>
References: <398980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398980#pullrequestreview-2810628632
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually upgrade to the new implementation of asdf that was rewritten in Go? It doesn't look like it to me, as I would expect that to require more significant changes to the packaging. I think without that, this upgrade will only result in a warning being printed when trying to use asdf, telling you to upgrade properly. Otherwise, it's going to behave the same as asdf 0.15.0.
