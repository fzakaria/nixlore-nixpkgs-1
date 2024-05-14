From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: 3.8.2 -> 3.9.0
Date: Tue, 14 May 2024 12:11:44 +0000
Message-ID: <306849.c2110043479@nixpkgs.nixlore.dev>
In-Reply-To: <306849@nixpkgs.nixlore.dev>
References: <306849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306849#issuecomment-2110043479
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update regressed libaom reverse dependencies pillow-heif, willow and others on aarch64-darwin. Wondering if we should pin 3.8.2 for aarch64-darwin or revert in the next staging cycle.

Discussion ongoing in #staging:nixos.org.
