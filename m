From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperv-daemons-bin-6.10.1 failed to build
Date: Mon, 26 Aug 2024 16:59:57 +0000
Message-ID: <337475.c2310657273@nixpkgs.nixlore.dev>
In-Reply-To: <337475@nixpkgs.nixlore.dev>
References: <337475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337475#issuecomment-2310657273
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[test.tar.gz](https://github.com/user-attachments/files/16751485/test.tar.gz)

extract it and try to build the flake: ` nixos-rebuild build --flake .#test`
