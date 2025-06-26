From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: keyboard compilation relies on the presence of `/bin/sh`
Date: Thu, 26 Jun 2025 08:54:05 +0000
Message-ID: <419829.c3007720847@nixpkgs.nixlore.dev>
In-Reply-To: <419829@nixpkgs.nixlore.dev>
References: <419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419829#issuecomment-3007720847
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not what I'm doing. I just wanted them to be mounted to tmpfs (with backups for NM connections and SSH keys ofc) before activation fills em up with content. 

And thx for the libc clarification
