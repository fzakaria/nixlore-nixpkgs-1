From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Wed, 20 Mar 2024 11:02:28 +0000
Message-ID: <297152.c2009308192@nixpkgs.nixlore.dev>
In-Reply-To: <297152@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#issuecomment-2009308192
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In general it is preferable to set meta.platforms = lib.platforms.all and then exclude any platforms on which the package is known not to build. For example, a package which requires dynamic linking and cannot be linked statically could use this.
> 
> this is quoted straight from the first link you sent!

Ah, you're right, my bad :sweat_smile:
