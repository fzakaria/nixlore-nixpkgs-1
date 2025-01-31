From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove linuxPackages.zfs alias
Date: Fri, 31 Jan 2025 15:34:46 +0000
Message-ID: <376115.c2627633684@nixpkgs.nixlore.dev>
In-Reply-To: <376115@nixpkgs.nixlore.dev>
References: <376115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376115#issuecomment-2627633684
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This breaks disko, because we need `pkgs.zfs` and have support for running zfs without NixOS just running through the CLI. I would like therefore revert this pull request. I had not a single case in all the time where zfs/zfsUnstable cli couldn't be used interchangeably in all the time I used zfs.~~
