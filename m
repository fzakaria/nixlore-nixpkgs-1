From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hidapi: 0.14.0 -> 0.14.0.post2
Date: Mon, 04 Nov 2024 12:29:02 +0000
Message-ID: <329704.c2454591154@nixpkgs.nixlore.dev>
In-Reply-To: <329704@nixpkgs.nixlore.dev>
References: <329704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329704#issuecomment-2454591154
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> e switched from the libusb backend to the hidraw backend as `HIDAPI_WITH_LIBUSB` is not set during the build. Is that inte

Agreed.

What do you think should be the default? libusb or hidraw for Linux?
