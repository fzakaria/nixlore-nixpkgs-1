From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Wed, 27 Dec 2023 22:48:22 +0000
Message-ID: <274212.c1870674092@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1870674092
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an issue with their backend. I can download the current version with neither:
- Old Link: https://download.todesktop.com/210203cqcj00tw1/morgen-3.1.4.deb (Error: 404)
- New Link: https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.4/linux/deb (Error: 500)

I can only download the newest version with:
https://dl.todesktop.com/210203cqcj00tw1/linux/deb/x64

How should we proceed in this case? Wait, until they have resolved the issue on their end? Or use the link which will always download the newest version - leading to hash mismatches from time to time. This should only be an issue for those that do not make use of the nixos cache though.
