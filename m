From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] paretosecurity: 0.1.3 -> 0.1.9
Date: Wed, 23 Apr 2025 21:43:00 +0000
Message-ID: <400574.c2825563745@nixpkgs.nixlore.dev>
In-Reply-To: <400574@nixpkgs.nixlore.dev>
References: <400574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400574#issuecomment-2825563745
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fixing it, also the problem is that go itself got bumped to 1.24 which is not available on 24.11. I'm trying to get it reverted back to 1.23.
