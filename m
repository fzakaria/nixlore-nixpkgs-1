From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba build hangs/deadlocks for i686-linux
Date: Thu, 15 Feb 2024 07:56:13 +0000
Message-ID: <287339.c1945532902@nixpkgs.nixlore.dev>
In-Reply-To: <287339@nixpkgs.nixlore.dev>
References: <287339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287339#issuecomment-1945532902
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly recommend to avoid doing i686 builds with a `/nix/store` that might get into inodes not fitting into 32 bits.  It's really painful in my experience (in my case btrfs that probably got high by doing terabytes of builds over its life).
