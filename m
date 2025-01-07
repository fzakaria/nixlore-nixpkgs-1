From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbsd.fsck: init
Date: Tue, 07 Jan 2025 22:37:26 +0000
Message-ID: <371707.c2576360248@nixpkgs.nixlore.dev>
In-Reply-To: <371707@nixpkgs.nixlore.dev>
References: <371707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371707#issuecomment-2576360248
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run github:nixos-bsd/nixbsd#openbsd-base.vm` should pull in a nixpkgs branch which has the original commits this was cherry-picked from and boot a vm image which has it packaged. fsck runs on boot so all you have to do is shut down uncleanly :)
