From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine: 9.0.1 -> 9.2.0, update licenses, enable BIOS, run NixOS tests, migrate to finalAttrs
Date: Sun, 16 Mar 2025 16:42:34 +0000
Message-ID: <389272.c2727535334@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272#issuecomment-2727535334
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test the NixOS module on BIOS because CSM on my system is broken so I can only boot UEFI. The built binaries work on QEMU outside of NixOS tho. @programmerlexi have you tested the NixOS module on BIOS (with this patch) or only with UEFI?
