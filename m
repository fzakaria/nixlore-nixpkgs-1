From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Thu, 13 Mar 2025 20:52:00 +0000
Message-ID: <388761.c2722664884@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2722664884
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested booting into refind on qemu for x86_64 and aarch64. It boots into the menu and can reboot, shutdown, reboot into "Computer Setup Utility"/firmware menu on both architectures. I didn't test booting an entire system, it'd be awesome if @chewblacka or a refind user (especially on aarch64) could review and test it too. No idea why aarch64 tests fail.
