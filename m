From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-disk-image.nix sometimes fails with "This operation requires a freshly checked filesystem. Please run e2fsck -fD on the filesystem."
Date: Mon, 30 Sep 2024 12:51:47 +0000
Message-ID: <345492.c2383104831@nixpkgs.nixlore.dev>
In-Reply-To: <345492@nixpkgs.nixlore.dev>
References: <345492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345492#issuecomment-2383104831
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the solution here is: Move away from `cptofs` to `mkfs.ext4`
