From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] Firefox: 139.0.4 -> 140.0; 128.11.0esr -> 128.12.0esr
Date: Tue, 24 Jun 2025 14:19:56 +0000
Message-ID: <419526.c3000704588@nixpkgs.nixlore.dev>
In-Reply-To: <419526@nixpkgs.nixlore.dev>
References: <419526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419526#issuecomment-3000704588
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt ~~I suspect we still need https://github.com/NixOS/nixpkgs/commit/1e700c2bfaccef30ca0b7acb55e73ece823b84f9. I'm going to test the hunch locally.~~ ~~Nevermind, looks like this patch is still in 25.05 branch. Weird.~~ Wait, I tricked myself while testing it. The patch is NOT present in 25.05 (I was looking at my own local changes. 🤦‍♂️) Will test with the workaround and report back.
