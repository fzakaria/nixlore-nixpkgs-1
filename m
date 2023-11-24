From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Fri, 24 Nov 2023 21:25:21 +0000
Message-ID: <269580.c1826093017@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1826093017
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should also explore the fstab generator for multi-devices in systemd stage 1.

I guess thats behing systemdStage1? The other option would be to not write to fstab, but generate the systemd mount and device units, as the fstab generator is not able to handle multi device filesystems yet. and we could potentially just generate those units using nix.
