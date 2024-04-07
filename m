From: "w1kee" <w1kee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RD image overlaps OS image
Date: Sun, 07 Apr 2024 19:08:29 +0000
Message-ID: <295660.c2041573125@nixpkgs.nixlore.dev>
In-Reply-To: <295660@nixpkgs.nixlore.dev>
References: <295660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295660#issuecomment-2041573125
X-GitHub-Login: w1kee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this issue started when i updated my os configuration flake, which updated the kernel version from 6.6.21 i think to 6.6.25.
i set `boot.kernelPackages` to a lower kernel version and the issue doesn't appear anymore for me.
