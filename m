From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: add missing lib.mkDefault for EspLocation
Date: Mon, 07 Jul 2025 16:13:06 +0000
Message-ID: <423231.c3045760565@nixpkgs.nixlore.dev>
In-Reply-To: <423231@nixpkgs.nixlore.dev>
References: <423231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423231#issuecomment-3045760565
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably need an assertion for that if there is no config check from upstream.

[fwupd#9015](https://github.com/fwupd/fwupd/pull/9015) adds a removal of trailing slashes from the `EspLocation`, so it's easiest to just wait for an updated release.

> We probably need an assertion for that if there is no config check from upstream.

That would be a good alternative.

> Please also rename the commit to match the commit format.

Hmm, I thought I had followed that, should it just be `nixos/fwupd` instead?
