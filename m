From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: Fails to open up any .zip file
Date: Fri, 19 Apr 2024 02:31:15 +0000
Message-ID: <304963.c2065638869@nixpkgs.nixlore.dev>
In-Reply-To: <304963@nixpkgs.nixlore.dev>
References: <304963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304963#issuecomment-2065638869
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yeah that's the `glib-networking` error that I referred to earlier. Odd that it's reoccurring, though; the existing fix seemed to do the trick last time with the exact same behavior.

Regardless, I'll do some more digging and come up with a fix on my fork. I can repro the error in a VM w/ NixOS 23.11 KDE, so I should have something soon-ish.
