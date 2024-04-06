From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Sat, 06 Apr 2024 23:46:19 +0000
Message-ID: <302138.c2041233954@nixpkgs.nixlore.dev>
In-Reply-To: <302138@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#issuecomment-2041233954
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder that all AArch64 and ARMv7 boards should be tried to be built, and success/failure compared to the parent commit (and upstream status). We might want to consider adding RISC-V to that checklist too. (Cross-compilation is fine and expected.)

Why those lower tier platforms too? Because they might expose different idiosyncrasies and changes that don't affect the other ecosystems, but require changes in our handling of mainline U-Boot.
