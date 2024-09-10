From: "debainz" <debainz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd or grub refuses to install in dual-boot efi partition, unable to get into NixOS after installation
Date: Tue, 10 Sep 2024 04:09:45 +0000
Message-ID: <339956.c2339568929@nixpkgs.nixlore.dev>
In-Reply-To: <339956@nixpkgs.nixlore.dev>
References: <339956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339956#issuecomment-2339568929
X-GitHub-Login: debainz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to auto partition first, then rewrite over with new partitions. Now experiencing issues with GRUB not replacing systemd for bootloader and systemd defaulting to the earliest build & not switching to the newest build, but I'll try to figure this out on my own.
