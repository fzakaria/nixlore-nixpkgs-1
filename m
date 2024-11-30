From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync build varies according to kernel cmdline ipv6.disable
Date: Sat, 30 Nov 2024 12:48:08 +0000
Message-ID: <360152.c2508951801@nixpkgs.nixlore.dev>
In-Reply-To: <360152@nixpkgs.nixlore.dev>
References: <360152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360152#issuecomment-2508951801
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @raboof's suggestion on matrix, `--enable-ipv6` skips the configure check, and defines HAVE_INET6 on my ipv6.disable=1 machine.
