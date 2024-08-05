From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant/hostapd: 2.10 -> 2.11
Date: Mon, 05 Aug 2024 18:38:11 +0000
Message-ID: <330386.c2269675184@nixpkgs.nixlore.dev>
In-Reply-To: <330386@nixpkgs.nixlore.dev>
References: <330386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330386#issuecomment-2269675184
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this come with an upstream regression on some chips: https://bugzilla.redhat.com/show_bug.cgi?id=2302577

We might want to revert upstream commit https://w1.fi/cgit/hostap/commit/?id=41638606054a09867fe3f9a2b5523aa4678cbfa5 until a proper fix land
