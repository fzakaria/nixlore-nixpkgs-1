From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Thu, 06 Feb 2025 19:21:05 +0000
Message-ID: <375144.c2640785503@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2640785503
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt can we somehow exclude playwright from such updates [a0cce8a](https://github.com/NixOS/nixpkgs/commit/a0cce8a31a159f96e32f1f94e4b8725b6fee9f21)? The lib depends on a specific driver version and must be updated using included update.sh. PR with such update #358638

> If a package is fragile and often breaks during these bulks updates, it may be reasonable to set passthru.skipBulkUpdate = true in the derivation. This decision should not be made on a whim and should always be supported by a qualifying comment.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#updating-packages-in-bulk-python-package-bulk-updates
