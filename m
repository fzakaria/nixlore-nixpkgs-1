From: "growler" <growler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logitech MX Master 3S constantly loses pairing since bluez: 5.76 -> 5.78
Date: Mon, 05 May 2025 09:51:01 +0000
Message-ID: <353090.c2850482443@nixpkgs.nixlore.dev>
In-Reply-To: <353090@nixpkgs.nixlore.dev>
References: <353090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353090#issuecomment-2850482443
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who, like me, found this while struggling with the same issue — as of 2025-05-05, it helps to switch _back_ to linuxPackages_latest (currently 6.14.4).

The upstream issue is hopefully fixed in bluez 5.82 but who knows when #400303 will be merged.
