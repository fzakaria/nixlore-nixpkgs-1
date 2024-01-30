From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 13:26:42 +0000
Message-ID: <284874.c1916846191@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1916846191
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais The `OVMFMSVars` derivation uses qemu to populate the nvram image, and it hangs on `8.2.0` (but not prior versions of qemu nor on `8.2.1`).

Would make more sense in a separate PR IMO.  There's no point holding up a simple QEMU update for the other stuff here.
