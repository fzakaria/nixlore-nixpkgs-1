From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openttd: clean up derivation, fix cross-compilation
Date: Wed, 04 Jun 2025 00:53:51 +0000
Message-ID: <413072.r2894515075@nixpkgs.nixlore.dev>
In-Reply-To: <413072@nixpkgs.nixlore.dev>
References: <413072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413072#pullrequestreview-2894515075
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm :) Tested cross compiling from x64 to aarch64, and building works, and it executes with boot.binfmt.emulatedSystems = ["aarch64-linux"];

Reviewed-by: Moredread <Moredread@users.noreply.github.com>
