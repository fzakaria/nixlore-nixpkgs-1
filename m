From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.10.9 -> 0.11.0
Date: Sun, 01 Dec 2024 14:36:20 +0000
Message-ID: <349492.c2509796560@nixpkgs.nixlore.dev>
In-Reply-To: <349492@nixpkgs.nixlore.dev>
References: <349492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349492#issuecomment-2509796560
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof yeah you're right.
I think the core issue is that I'm using these modules since before these modules were introduced and I wasn't really aware we even have a mautrix-whatsapp module (or forgot about it). For signal I touched the module if necessary even though I don't use it.

Thank you for bringing this to my attention.
I'll make sure to update stuff on my own there and ping people using it if it's a non-trivial change.
