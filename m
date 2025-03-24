From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Mon, 24 Mar 2025 07:46:16 +0000
Message-ID: <353665.c2747183400@nixpkgs.nixlore.dev>
In-Reply-To: <353665@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#issuecomment-2747183400
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Howdy. If you re-push, we likely have to re-test. I don't currently have merge, but will try to get someone who does.

oh, derp.

I have a script which rebases all my open branches on top of `master`, and this of course is no exception.

I can try to exclude PR branches from the script, but then I'd effectively be maintaining two branches for each I/P PR ... since I dogfood these PRs and e.g. am actually running Nebula in production so I need my version of the changes to be rebased on top of `master` so I can update my systems.

I haven't had trouble with this in the past, usually things eventually get merged.

@numinit do you have any advice for me on how to best deal with this without causing annoyance to anyone else in the review process? Is this just a case of needing to get someone's attention be able to merge?
