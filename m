From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Mon, 15 Jul 2024 22:39:34 +0000
Message-ID: <326770.c2229553439@nixpkgs.nixlore.dev>
In-Reply-To: <326770@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#issuecomment-2229553439
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested a few approaches but they didn't work out:
- DYLD injection (not working with SIP and codesigned apps, despite not having a hardened runtime) - this is a great thing actually 😅 
- Using `/usr/bin/defaults` to disable Sparkle - works, but it's impure and it feels like it belongs more in a Nix-Darwin / Home-Manager setup.

Parking this for now until upstream gives us a way to disable updates.
