From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Sat, 11 Jan 2025 04:18:37 +0000
Message-ID: <333467.c2585058710@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2585058710
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get some movement on this? @alyssais @vcunat IIRC it needs to go through staging.

I think my bcachefs-tools is now officially 1 year out of date lol.

@leona-ya boot with kernel parameter `boot.debug1devices` and manually mount it, run dmesg etc. I have xfs + luks on my laptop, so maybe I can test as well, just don't want to spend ages compiling.
