From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: how to specify custom import procedure
Date: Fri, 01 Mar 2024 02:38:12 +0000
Message-ID: <278418.c1972359458@nixpkgs.nixlore.dev>
In-Reply-To: <278418@nixpkgs.nixlore.dev>
References: <278418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278418#issuecomment-1972359458
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, `boot.zfs.devNodes` can be used to pin the device, but currently it will probably only work if the pool only has one device—I haven’t tested it.
