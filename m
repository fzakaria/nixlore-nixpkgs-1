From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Sun, 14 Jan 2024 22:30:17 +0000
Message-ID: <279552.c1891093127@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-1891093127
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, what I had to do was add gcc12 and gcc-arm-embedded to fix those errors but now I have gotten back to thoses errors, and I'm not too hopeful for fixing them but I am going to try some more.

I am quite surprised you have to encounter them. Firmware part _is_ building, the only thing missing is the flash script, right?

If not, please share your buildconfig.
