From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 28 Jan 2024 07:21:17 +0000
Message-ID: <270727.c1913483878@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913483878
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so my issue can be fixed by removing the leading slash [here](https://github.com/NixOS/nixpkgs/blob/f7d3fbd8732307ce461f8f01e54db6be47240c93/nixos/modules/services/x11/xserver.nix#L713).
But that is not a good solution in general, paths in nixpkgs / nixos simply do not adhere to a normal form
