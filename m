From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.2.0 -> 9.2.2
Date: Thu, 27 Feb 2025 05:35:39 +0000
Message-ID: <385474.c2686959263@nixpkgs.nixlore.dev>
In-Reply-To: <385474@nixpkgs.nixlore.dev>
References: <385474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385474#issuecomment-2686959263
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://download.qemu.org/ interestingly does not list 9.2.1. though `nix-update --version=9.2.1 qemu ` happily updated the version

https://www.qemu.org/ also lists that 9.2.2 is the latest available in that series. so it could be bumped to that as of 3 days ago
