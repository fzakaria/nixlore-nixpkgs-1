From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Sat, 24 Aug 2024 09:13:16 +0000
Message-ID: <303262.c2308243524@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2308243524
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oluceps can you run `strace -f -s512 -e mount nixos-rebuild switch` as root? And give us the output?

Here's the log, `sudo strace -f -s512 -e mount nixos-rebuild switch --flake .`
https://pb.nyaw.xyz/famous-squirrel.txt
