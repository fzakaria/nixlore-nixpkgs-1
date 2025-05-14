From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pickledb python package
Date: Wed, 14 May 2025 16:05:05 +0000
Message-ID: <405922.c2880786890@nixpkgs.nixlore.dev>
In-Reply-To: <405922@nixpkgs.nixlore.dev>
References: <405922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405922#issuecomment-2880786890
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still have to add the new package definition to [the top-level python-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix).

I also noticed that there's still a fixup commit here, if you could squash it that'd be great. 😊
