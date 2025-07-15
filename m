From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard: 1.1.3 -> 1.1.4
Date: Tue, 15 Jul 2025 20:59:45 +0000
Message-ID: <425466.c3075633265@nixpkgs.nixlore.dev>
In-Reply-To: <425466@nixpkgs.nixlore.dev>
References: <425466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425466#issuecomment-3075633265
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux building usbguard and nixosTests.usbguard work.

Looks like there were no disruptive changes.
Changelog: https://github.com/USBGuard/usbguard/releases/tag/usbguard-1.1.4

Will likely merge in a while, if noone protests.

Afterwards I (or someone else) can drop the pin on protobuf_29. This usbguard release carries a fix for the protobuf 30.0 API changes.
