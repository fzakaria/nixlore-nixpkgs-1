From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] overwitch, nixos/overwitch: init at 1.0
Date: Mon, 29 Apr 2024 23:44:46 +0000
Message-ID: <269278.c2083877638@nixpkgs.nixlore.dev>
In-Reply-To: <269278@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278#issuecomment-2083877638
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason is because what you want is actually `libusb1`. But why does `libusb` work locally? I dunno. It still seems to work locally with just `libusb` even though I don't see a `libusb` attr anywhere and all of the other packages I saw seemed to refer to `libusb1`.

Are you still interested in working on/maintaining this? I don't have a device to test this with but I can make a review.
