From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update to latest
Date: Sat, 15 Feb 2025 03:29:28 +0000
Message-ID: <378083.c2660696438@nixpkgs.nixlore.dev>
In-Reply-To: <378083@nixpkgs.nixlore.dev>
References: <378083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378083#issuecomment-2660696438
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should actually prioritize this one for backporting to 24.11. I just discovered that 24.11 is affected by that API 35 release hash changing too, and was unaware until now. Let me see what I can do for testing this one and prioritizing a merge and backport.
