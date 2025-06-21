From: "TheAwesomeHwyh" <TheAwesomeHwyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch: permission denied when creating symlink automatically
Date: Sat, 21 Jun 2025 03:40:02 +0000
Message-ID: <418587.c2993294499@nixpkgs.nixlore.dev>
In-Reply-To: <418587@nixpkgs.nixlore.dev>
References: <418587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418587#issuecomment-2993294499
X-GitHub-Login: TheAwesomeHwyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else is having the same problem, the correct command is `sudo nixos-rebuild switch`, not just `nixos-rebuild switch`.
