From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: fix build for FreeBSD
Date: Mon, 10 Mar 2025 08:26:12 +0000
Message-ID: <387712.c2709775717@nixpkgs.nixlore.dev>
In-Reply-To: <387712@nixpkgs.nixlore.dev>
References: <387712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387712#issuecomment-2709775717
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only one of these I'm dead set on actually being isLinux is alsa, since even though that one can compile on freebsd, it pulls in pipewire source code which uses linuxisms, and less so, bluez, since it is several dependencies and I don't want the giant && chain. The others I will attempt to switch to isAvailable.
