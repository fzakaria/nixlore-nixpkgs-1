From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman: blueman-manager fails to activate via D-BUS
Date: Thu, 18 Jul 2024 13:38:23 +0000
Message-ID: <315173.c2236547893@nixpkgs.nixlore.dev>
In-Reply-To: <315173@nixpkgs.nixlore.dev>
References: <315173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315173#issuecomment-2236547893
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider checking if [Bluetooth](https://wiki.gentoo.org/wiki/Bluetooth) driver is initializing correctly at `dmesg` and `hciconfig`.
On my case, it wasn't. (I had to manually enable the driver for my motherboard.)
