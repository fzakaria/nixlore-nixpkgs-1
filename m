From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.17 -> 1.9.17p1
Date: Tue, 01 Jul 2025 15:02:14 +0000
Message-ID: <421314.c3024424902@nixpkgs.nixlore.dev>
In-Reply-To: <421314@nixpkgs.nixlore.dev>
References: <421314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421314#issuecomment-3024424902
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anybody interpret the darwin CI failures? Otherwise I'd merge this in a few hours.

@leona-ya is there a reason you removed the 24.11 backport for a different reason than it not being supported anymore? This looks rather serious (privilege escalation for local users) and easy to fix at the same time so I think it would be a good candidate to still backport it.
