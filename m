From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clamav: ensure freshclam starts first
Date: Mon, 27 Nov 2023 05:26:07 +0000
Message-ID: <270290.c1827145208@nixpkgs.nixlore.dev>
In-Reply-To: <270290@nixpkgs.nixlore.dev>
References: <270290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270290#issuecomment-1827145208
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes i dont think the prestart is needed anymore.

The wants sounds like a good idea, let me double check the specifics of wants to make sure i havent missed something and come back to you.

Im glad to have found another clamav user. I was thinking its super confusing to me that there is no way to run the scanner periodically with just a config switch. I was thinking of adding a scanner setting with a timer associated to it. Let me know if its something you would be interested in.
