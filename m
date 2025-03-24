From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils 1.7 is broken
Date: Mon, 24 Mar 2025 17:54:35 +0000
Message-ID: <261394.c2748972707@nixpkgs.nixlore.dev>
In-Reply-To: <261394@nixpkgs.nixlore.dev>
References: <261394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261394#issuecomment-2748972707
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I just hit the same error message, symptoms with erofs-utils 1.8.2 (?).  My use case was using the mounted erofs dir as a lower dir for an overlay, and when I tried to do stuff on the overlay those errors appeared.  Sorry, I don't have a good setup to reproduce or dig in, I had to switch to squashfs, but in case anyone else is seeing the same.

FWIW it worked (strangely) on my desktop (within an nspawn container I had granted loop device access + related capabilities, to boot) but not on the system I was deploying to, for whatever reason.
