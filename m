From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: Add default and fallback shell
Date: Sun, 05 Oct 2025 19:56:32 +0000
Message-ID: <356269.c3369287726@nixpkgs.nixlore.dev>
In-Reply-To: <356269@nixpkgs.nixlore.dev>
References: <356269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356269#issuecomment-3369287726
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to figure out if this has security implications. Can `shell_fallback` allow someone whose shell is set to `/usr/sbin/nologin` or `/bin/false` to login when they otherwise would be denied?

I've tested a bit around and it seems like that fallback is only used if there is no shell configured for the user.
