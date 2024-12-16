From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking `wakeOnLan` broken networkd DHCP
Date: Mon, 16 Dec 2024 21:36:36 +0000
Message-ID: <339082.c2546856636@nixpkgs.nixlore.dev>
In-Reply-To: <339082@nixpkgs.nixlore.dev>
References: <339082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339082#issuecomment-2546856636
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that clearly isn't working, presumably because I'm not actually using systemd-networkd I assume.

The `.link` files are used even when systemd-networkd is not enabled. See https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2546846218 for details.
