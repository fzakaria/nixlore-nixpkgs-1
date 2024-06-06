From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.3 -> 2.40.1
Date: Thu, 06 Jun 2024 11:49:26 +0000
Message-ID: <309805.c2152191634@nixpkgs.nixlore.dev>
In-Reply-To: <309805@nixpkgs.nixlore.dev>
References: <309805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309805#issuecomment-2152191634
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: This update also caused a regression with detecting the UUID of some special LUKS devices (maybe only if the LUKS device contains a LVM). I haven't reported this upstream yet, will do later.
Some more context is in https://discourse.nixos.org/t/nixos-24-05-upgrade-no-boot-device/46335, which is quite analogous to what I experienced.
