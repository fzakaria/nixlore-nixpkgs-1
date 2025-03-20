From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 20 Mar 2025 09:54:41 +0000
Message-ID: <391329.c2739789592@nixpkgs.nixlore.dev>
In-Reply-To: <391329@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#issuecomment-2739789592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue here, is that a lot of sysfs paths depend on kernel modules being loaded, which may happen at a later time.

sysctl has the same problem. I usually work around it by loading the kernel module already in the initrd.
