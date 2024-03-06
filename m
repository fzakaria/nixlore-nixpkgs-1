From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Wed, 06 Mar 2024 19:02:11 +0000
Message-ID: <293017.c1981582638@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-1981582638
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, together with the 6.6.17-xanmod1 kernel on a Pulse 15 Gen 1, using the tuxedo-drivers package from this PR instead of tuxedo-keyboard works flawlessly, afaict (i.e. hardware works, tuxedo control center works, no errors in dmesg).

:+1: nice. As no-one else took a stance, I think its best if we keep the old nix module and just introduce a new one? If no-one opposes that, I will do that for now.

Edit: rethought, as no one did have a concrete opinion on this, I will just rename the old module, as that prevents evaluation clutter, and its a very common thing in nixpkgs.
