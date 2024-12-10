From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-pecl: fix strictDeps
Date: Tue, 10 Dec 2024 19:45:23 +0000
Message-ID: <361855.c2532715101@nixpkgs.nixlore.dev>
In-Reply-To: <361855@nixpkgs.nixlore.dev>
References: <361855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361855#issuecomment-2532715101
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol apologies, I forgot to post my comment about testing `php84Extensions.rrd` on both macOS and Linux, it builds for me, so I'm not sure what is going on with ofborg. And I ran a GC since I built a staging stdenv, I can't test it again right now.
Can you help me what else is needed before we can merge this?
