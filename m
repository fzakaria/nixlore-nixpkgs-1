From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Thu, 28 Nov 2024 08:39:30 +0000
Message-ID: <359027.c2505546275@nixpkgs.nixlore.dev>
In-Reply-To: <359027@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#issuecomment-2505546275
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was intentionally undone: https://github.com/arch1t3cht/Aegisub/commit/6dda04da9fd9b43a22266fdb1c4fa293b418e3db.

I wonder if there’s anything we can do to get at the private symbols here? (Or we could just re‐re‐re‐revert it ourselves and choose broken IME support over a broken build.)
