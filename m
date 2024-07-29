From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Mon, 29 Jul 2024 15:48:24 +0000
Message-ID: <330854.c2256285898@nixpkgs.nixlore.dev>
In-Reply-To: <330854@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#issuecomment-2256285898
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that'd be more appropriate, yeah. Also, I just tested that we can run `pytest skfuzzy` in the checkPhase to point to the appropriate directory.
