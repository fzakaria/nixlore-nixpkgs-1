From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: regression bcachefs cannot be used with /dev/disk/by-* anymore
Date: Thu, 01 Feb 2024 13:25:48 +0000
Message-ID: <268123.c1921321019@nixpkgs.nixlore.dev>
In-Reply-To: <268123@nixpkgs.nixlore.dev>
References: <268123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268123#issuecomment-1921321019
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this IIRC only fixes the non systemd-initrd initrd stage. Have the same problem with a systemd stage 1 system
