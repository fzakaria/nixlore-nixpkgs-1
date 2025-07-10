From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl88x2bu fails to build under kernel v6.15 (latest)
Date: Thu, 10 Jul 2025 07:35:06 +0000
Message-ID: <423705.c3056078400@nixpkgs.nixlore.dev>
In-Reply-To: <423705@nixpkgs.nixlore.dev>
References: <423705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423705#issuecomment-3056078400
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update here:

I had a commit that updated the source and while it seemed to build fine, being on master broke my Nixos in other ways so I downgraded back to 25.05.

As such I wasn't able to test the update to the driver as much as I would have liked to, so not planning on up streaming yet. Maybe will give it another go in a bit.

https://github.com/antholeole/nixpkgs/tree/oleina/rtl8852bu

My patch most likely didn't break anything but I can't be sure.
