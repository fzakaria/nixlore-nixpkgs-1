From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_usb, nixos/pam-usb: drop
Date: Mon, 22 Jan 2024 20:57:52 +0000
Message-ID: <264369.c1904804675@nixpkgs.nixlore.dev>
In-Reply-To: <264369@nixpkgs.nixlore.dev>
References: <264369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264369#issuecomment-1904804675
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity / maybe even for my issue tracker: what would you say needs to be done upstream (considering my fork as upstream) to keep this in / get it back in? Could you give me a summary or like that?

The ideal would be a NixOS test, i.e. a QEMU VM test scenario with an emulation of the USB key and you or someone else taking the maintenance ship of this code, the module code and the package code in nixpkgs.
