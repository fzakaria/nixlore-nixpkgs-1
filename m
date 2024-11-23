From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new xen option fails to work
Date: Sat, 23 Nov 2024 07:44:55 +0000
Message-ID: <350051.c2495386602@nixpkgs.nixlore.dev>
In-Reply-To: <350051@nixpkgs.nixlore.dev>
References: <350051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350051#issuecomment-2495386602
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. I went down the [rabbit](https://github.com/QubesOS/qubes-issues/issues/4604) [hole](https://github.com/QubesOS/qubes-issues/issues/8825) with qubes-issues and tried your option (where xen complains about non knowing the option `hwp=off` and it isnt documented in the official [xen docs](https://xenbits.xen.org/docs/4.19-testing/misc/xen-command-line.html#cpufreq)) until I added "cpufreq=none" and my system worked, again. Until I plugged in the power. Then it frooze.
I guess I give xen another try once https://github.com/NixOS/nixpkgs/pull/341429 has been merged.
