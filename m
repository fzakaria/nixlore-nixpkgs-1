From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Fix regression in builder script
Date: Sun, 08 Sep 2024 07:22:54 +0000
Message-ID: <323962.c2336578501@nixpkgs.nixlore.dev>
In-Reply-To: <323962@nixpkgs.nixlore.dev>
References: <323962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323962#issuecomment-2336578501
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you rebase this ?

secure-boot test fails on master:
`Exception: command `sbctl sign /boot/EFI/nixos/*bzImage.efi` failed (exit code 1)`
