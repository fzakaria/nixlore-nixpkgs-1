From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guix: ~/.guix-home/profile/etc/profile not sourced
Date: Wed, 07 Feb 2024 13:22:20 +0000
Message-ID: <286990.c1932041078@nixpkgs.nixlore.dev>
In-Reply-To: <286990@nixpkgs.nixlore.dev>
References: <286990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286990#issuecomment-1932041078
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the display manager sources the .profile here:

https://github.com/NixOS/nixpkgs/blob/15ded236bc94cd3233bf4c35df6bb3aaad949977/nixos/modules/services/x11/display-managers/default.nix#L62-L64
