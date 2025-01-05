From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng shouldn't strip kernel modules
Date: Sun, 05 Jan 2025 22:49:53 +0000
Message-ID: <368249.c2571777239@nixpkgs.nixlore.dev>
In-Reply-To: <368249@nixpkgs.nixlore.dev>
References: <368249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368249#issuecomment-2571777239
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I wonder if we should just not bother with stripping binaries in initrd. It only saves like 1MiB in initrd size.
