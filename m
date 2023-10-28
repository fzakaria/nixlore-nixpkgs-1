From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multitail: 7.0.0 -> 7.1.1
Date: Sat, 28 Oct 2023 12:46:21 +0000
Message-ID: <263859.r1702785506@nixpkgs.nixlore.dev>
In-Reply-To: <263859@nixpkgs.nixlore.dev>
References: <263859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263859#pullrequestreview-1702785506
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The value `https://github.com/halturin/multitail` of `meta.homepage` is out of date, as the fetcher actually sources it from `https://github.com/folkertvanheusden/multitail/` instead.

Looking further the `folkertvanheusden` version is also Apache2, compared to the `halturin` version which is GPL2.
