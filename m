From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Tue, 06 Aug 2024 11:49:04 +0000
Message-ID: <332695.c2271100194@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2271100194
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nor documentation about the tool anywhere 

I don't know why you searched the documentation from PR introducing the tool. It is documented in libnixf README:

https://github.com/nix-community/nixd/tree/main/libnixf#standalone-tools-provided-along-libnixf

> basically non-existent

No.

> While I'm generally in favor of this, the output sometimes lacks detail, and it's desirable to run some of the checks locally

Currently this most fancy way of rendering the diagnostic is using the nixd language server. Other rendering techniques like TUI are not implemented.
