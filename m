From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: disable mbrola by default because it is very big
Date: Sun, 22 Oct 2023 04:15:33 +0000
Message-ID: <261281.c1773988825@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281#issuecomment-1773988825
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add a NixOS option to set `cfg.speechSynthesisSupport = false` for all applicable packages? Something like `accessibility.enable = false`?

I've noticed this creeping up in `firefox/librewolf`, `thunderbird/betterbird` and `okular` and i find it a hassle to look out for this and to override each package individually. And i think this should be disabled by default because i guess for 99.9% of users this is wasted space, time, attack surface etc.
