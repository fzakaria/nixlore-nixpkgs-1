From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guestmount fails due to mismatched appliance
Date: Wed, 21 Aug 2024 22:54:33 +0000
Message-ID: <280881.c2303250647@nixpkgs.nixlore.dev>
In-Reply-To: <280881@nixpkgs.nixlore.dev>
References: <280881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280881#issuecomment-2303250647
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So right now, I'm still patching my local libguestfs to 1.46.0 for now, but I think I'll give up on it: I don't think I have time to commit to fixing the issue with building the guestfs appliance myself, and even if I did dedicate that time I certainly can't dedicate time to maintaining the build for it, and it doesn't seem like many other people have time and are interested.

Instead, I think I'll stick with `qemu-nbd` as a means to mount virtual disk images. This is a pretty different approach from using guestfs but it works for me.

It would be great to cross this issue off sometime if anyone does have the desire and drive to do so.
