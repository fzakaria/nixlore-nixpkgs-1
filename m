From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Mon, 06 Jan 2025 11:25:24 +0000
Message-ID: <355928.c2572913345@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#issuecomment-2572913345
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had planned to test it during holidays and completely forgot about it sry.
I built "mptcpd" but the bin/ folder doesn't contain mptcpd (the main program), just `mptcpize` (that I tried to run on a curl call without success, but maybe I used it wrong).
mptcpd allows to select a path management (how to create TCP subflows) via a plugin system so it would be nice to have at least one of them (I found 2 in the plugins folder anyway).
https://manpages.debian.org/testing/mptcpd/mptcpd.8.en.html
