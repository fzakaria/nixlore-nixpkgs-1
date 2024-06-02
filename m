From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 2ship2harkinian
Date: Sun, 02 Jun 2024 14:14:57 +0000
Message-ID: <316326.c2143871223@nixpkgs.nixlore.dev>
In-Reply-To: <316326@nixpkgs.nixlore.dev>
References: <316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316326#issuecomment-2143871223
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using steam-run instead of appimage-run and it's working great with no obvious issues, but I'm by no means a Zelda expert.

`nix-shell -p steam-run.out --run 'cd /path/to/appimage && steam-run ./2ship.appimage'`

![image](https://github.com/NixOS/nixpkgs/assets/37268985/a9d27d07-fa14-42c9-b2ef-0b9bc3eb16b6)
