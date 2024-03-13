From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.0a3 -> 3.13.0a5
Date: Wed, 13 Mar 2024 14:05:05 +0000
Message-ID: <289190.c1994485979@nixpkgs.nixlore.dev>
In-Reply-To: <289190@nixpkgs.nixlore.dev>
References: <289190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289190#issuecomment-1994485979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, feel free to push it on top, but let's start using `lib.enableFeature`. I'm also torn on whether it should be `enableGIL` or `disableGIL`. Is the idea that the prefix reflects the default? That seems problematic, as it might change at any time, changing the API surface. Slight preference for sticking with `enable`.
