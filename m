From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop : unsupported key ring, the database cannot be opened
Date: Thu, 12 Jun 2025 06:03:41 +0000
Message-ID: <415765.c2965228197@nixpkgs.nixlore.dev>
In-Reply-To: <415765@nixpkgs.nixlore.dev>
References: <415765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415765#issuecomment-2965228197
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.
Indeed, to solve the issue, I had to add  `--password-store=gnome-libsecret` to the Exec line of my .desktop file.
Not very handy though...
Hopefully, this issue will be solved soon : https://github.com/electron/electron/issues/47436
