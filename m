From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix/nixos randomly loosing access to /dev/null
Date: Thu, 22 Feb 2024 22:55:59 +0000
Message-ID: <286716.c1960471735@nixpkgs.nixlore.dev>
In-Reply-To: <286716@nixpkgs.nixlore.dev>
References: <286716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286716#issuecomment-1960471735
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you show the output of `cat /etc/passwd && ls -l /dev/null` on the misbehaving system?
