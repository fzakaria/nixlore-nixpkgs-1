From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] d2: 0.9.0 -> 0.11.0
Date: Sat, 12 Dec 2026 18:51:54 +0000
Message-ID: <600987.c7657788251@nixpkgs.nixlore.dev>
In-Reply-To: <600987@nixpkgs.nixlore.dev>
References: <600987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600987#issuecomment-7657788251
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another fix, that might fix the darwin build, new tests have been added that requires local network. Either remove the tests or do this. I figured if it works this is good enough.
