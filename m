From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Mixed Mode Booting with systemd-boot
Date: Wed, 27 Dec 2023 22:21:13 +0000
Message-ID: <277181.c1870662945@nixpkgs.nixlore.dev>
In-Reply-To: <277181@nixpkgs.nixlore.dev>
References: <277181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277181#issuecomment-1870662945
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usecase is not supported currently with `systemd-boot`. From my understanding, installing `systemd-boot` from a 32bit `bootctl` version would do what you want but getting there might requires ugly hacks.
