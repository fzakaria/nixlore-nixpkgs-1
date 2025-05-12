From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.99.32846 -> 1.100.03093
Date: Mon, 12 May 2025 08:40:32 +0000
Message-ID: <406381.c2871485931@nixpkgs.nixlore.dev>
In-Reply-To: <406381@nixpkgs.nixlore.dev>
References: <406381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406381#issuecomment-2871485931
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can *probably* land this without waiting for https://github.com/NixOS/nixpkgs/issues/405528#issuecomment-2866110291 since I noticed that vscodium ships a [`disable-signature-verification.patch`](https://github.com/VSCodium/vscodium/blob/1.100.03093/patches/disable-signature-verification.patch). Testing installing extensions *in various ways* are still appreciated before I get back to my home laptop :-)
