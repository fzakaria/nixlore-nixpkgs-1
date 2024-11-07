From: "robinkrahl" <robinkrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hidapi: 0.14.0 -> 0.14.0.post2
Date: Thu, 07 Nov 2024 18:09:26 +0000
Message-ID: <329704.c2462912448@nixpkgs.nixlore.dev>
In-Reply-To: <329704@nixpkgs.nixlore.dev>
References: <329704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329704#issuecomment-2462912448
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> What do you think should be the default? libusb or hidraw for Linux?

I only noticed the difference because I was debugging an issue that only occurred with the packaged `hidapi`, not with the wheel from PyPI, so `libusb` would have been more convenient.  But generally, `hidraw` is probably the more sensible default to avoid additional dependencies and keep things simple.

I think this means that `libusb` and `udev` can be removed from the NixOS package, right?  Shall I create a PR or will you take care of it?
