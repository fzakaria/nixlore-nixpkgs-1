From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: fix tests on zfs
Date: Wed, 28 May 2025 08:32:36 +0000
Message-ID: <404279.c2915448213@nixpkgs.nixlore.dev>
In-Reply-To: <404279@nixpkgs.nixlore.dev>
References: <404279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404279#issuecomment-2915448213
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cryptsetup and pkgsLLVM.cryptsetup both build and run with a cherry pick against master.
