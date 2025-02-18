From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: torch is not used when testing wheels
Date: Tue, 18 Feb 2025 20:10:32 +0000
Message-ID: <382961.c2666834133@nixpkgs.nixlore.dev>
In-Reply-To: <382961@nixpkgs.nixlore.dev>
References: <382961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382961#issuecomment-2666834133
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle thank you for the insight

motivation is not to build `torch` when building `tables`, given it's not a runtime dependency. 

we can bring it back but allow users to disable it via `override`
