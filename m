From: "audishos" <audishos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics glitches in electron apps
Date: Tue, 06 Aug 2024 21:56:43 +0000
Message-ID: <332512.c2272219655@nixpkgs.nixlore.dev>
In-Reply-To: <332512@nixpkgs.nixlore.dev>
References: <332512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332512#issuecomment-2272219655
X-GitHub-Login: audishos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau ty for sharing! I hadn't considered overriding the electron version, but that fixes Vesktop for me. This is a much more elegant solution and I'm able to build it using the latest Vesktop version too!

Spotify looks like it's just pulling the binary from snap so no possibility to override electron versions. This isn't as big of a deal for me though. I'll just use a 3rd party client (if only I could get QT themes working correctly :cry:) or a TUI.

Very helpful! Thanks again!

Edit: Oh and almost forgot, for tracking purposes, my GPU is an RX480
