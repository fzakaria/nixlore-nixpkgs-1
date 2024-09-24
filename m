From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add support for netbsd
Date: Tue, 24 Sep 2024 13:02:53 +0000
Message-ID: <344157.c2371213375@nixpkgs.nixlore.dev>
In-Reply-To: <344157@nixpkgs.nixlore.dev>
References: <344157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344157#issuecomment-2371213375
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before we've talked about not including the Python parts of libpsl when we can't cross compile Python. Can't we do that?

Sure, but I actually, I don't want this dependency at all in libcurl. As far as I can see, no package really needs it.
