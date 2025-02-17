From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "python3Packages.beancount: 2.3.6 -> 3.0.0"
Date: Mon, 17 Feb 2025 13:44:05 +0000
Message-ID: <382819.c2663181704@nixpkgs.nixlore.dev>
In-Reply-To: <382819@nixpkgs.nixlore.dev>
References: <382819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382819#issuecomment-2663181704
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please take a look at [`master`/doc/languages-frameworks/python.section.md#updating-packages-in-bulk-python-package-bulk-updates](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#updating-packages-in-bulk-python-package-bulk-updates)

Added `passthru.skipBulkUpdate = true` if I understood correctly.
