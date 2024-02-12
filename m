From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luksroot: add integritysetup into initramfs
Date: Mon, 12 Feb 2024 20:21:03 +0000
Message-ID: <281894.c1939509791@nixpkgs.nixlore.dev>
In-Reply-To: <281894@nixpkgs.nixlore.dev>
References: <281894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281894#issuecomment-1939509791
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would move this into the sister PR otherwise the package is unused and would only increase initramfs size. There it should also be possible to gate it behind the correct options.

Done, moved to https://github.com/NixOS/nixpkgs/pull/281895.
