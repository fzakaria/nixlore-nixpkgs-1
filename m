From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kernel linux-config-6.6.28-6.6.31
Date: Mon, 17 Jun 2024 16:28:54 +0000
Message-ID: <320372.c2173846354@nixpkgs.nixlore.dev>
In-Reply-To: <320372@nixpkgs.nixlore.dev>
References: <320372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320372#issuecomment-2173846354
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more into this,
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-rpi.nix#L36-L42

This patch is no longer necessary.
