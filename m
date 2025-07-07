From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 07 Jul 2025 06:43:21 +0000
Message-ID: <422331.c3043660367@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3043660367
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce it while in console but with a sway session open that doesn't happen.

Same here: works between virtual terminals, but stops as soon as I'm in the one running the X server.
It looks almost like your keyboard is not in raw mode.
