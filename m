From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Sun, 22 Sep 2024 09:40:50 +0000
Message-ID: <341357.c2366395396@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2366395396
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Looks like that when scrolling through their code. I'd have expected this to be generic. Another possibility would be to replace the `/EFI/BOOT/BOOTX64.EFI` in the ESP directly. That would - however - also make your system non-recoverable if anything goes wrong in the early boot stages (i.e. before the emergency shell or if the emergency shell is deactivated)
