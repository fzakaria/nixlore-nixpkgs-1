From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/systems: move kernel configuration out of the platform structure
Date: Wed, 25 Jun 2025 15:06:17 +0000
Message-ID: <419895.c3005135234@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895#issuecomment-3005135234
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @OPNA2608 @r-burns for POWER expertise – I notice that we have a separate `lib.systems.example.powernv` and that the upstream kernel does not default to `powernv_defconfig`, but that we have been using it unconditionally for all POWER kernels. Is that correct, and is choosing 4 KiB pages and turning on PATA support for PowerNV a good idea?
