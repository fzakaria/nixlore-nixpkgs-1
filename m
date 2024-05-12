From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 12 May 2024 22:24:03 +0000
Message-ID: <310474.c2106393894@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2106393894
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a reliable source can't be found, the only option might be to use something like [`requireFile`](https://nixos.org/manual/nixpkgs/unstable/#requirefile) and require users supply the .deb file themselves, provided they can do that reliably. But also, *maybe* the firewall is due to the lack of a normal browser-looking user agent? We might have to fool the host web server into thinking we're just an innocuous user trying to install their software :sweat_smile:
