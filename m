From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 02 Jun 2025 23:13:35 +0000
Message-ID: <395169.c2932828705@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2932828705
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strangely, evaluation now uses 450+GB of RAM before being OOM-killed by the system.
> 
> Here is the definition in context: [jwiegley/nix-config@`master`/overlays/10-emacs.nix#L1105](https://github.com/jwiegley/nix-config/blob/master/overlays/10-emacs.nix?rgh-link-date=2025-06-02T16%3A34%3A08.000Z#L1105)

@jwiegley Just to clarify, are you saying that the Emacs-only rebuild tried to consume 450+GB of memory? Or was that memory usage from your attempt to rebuild the entire world with the patched ld64?
