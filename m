From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iso-image: rEFInd is not shown
Date: Tue, 11 Mar 2025 20:07:34 +0000
Message-ID: <389050.c2715589712@nixpkgs.nixlore.dev>
In-Reply-To: <389050@nixpkgs.nixlore.dev>
References: <389050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389050#issuecomment-2715589712
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did stupid simple `dd if=/dev/working of=/dev/not-working oflag=sync bs=8M status=progress` and it worked! I can boot my machine again (I promise, I will reinstall my OS tomorrow)!

EDIT: reinstalled OS, boot problem disappeared
