From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules
Date: Sat, 07 Jun 2025 12:18:17 +0000
Message-ID: <414725.c2952423453@nixpkgs.nixlore.dev>
In-Reply-To: <414725@nixpkgs.nixlore.dev>
References: <414725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414725#issuecomment-2952423453
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VirtualBox 7.1.10 is the first version to support Linux kernel 6.15.

Update to version 7.1.10 is already in `master` (see https://github.com/NixOS/nixpkgs/pull/414106), so it should only be a matter of time until it reaches `nixos-unstable`.

Related: https://github.com/NixOS/nixpkgs/issues/412144
