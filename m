From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresqlBackup: add --rsyncable to compression programs
Date: Wed, 29 Nov 2023 21:43:30 +0000
Message-ID: <270126.c1832747080@nixpkgs.nixlore.dev>
In-Reply-To: <270126@nixpkgs.nixlore.dev>
References: <270126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270126#issuecomment-1832747080
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey hey, looks good to me. Honestly, I think it may be worth omitting the option and simply always adding `--rsyncable` for supported compression tools. Can always add it later, if somebody complains.

Would be fine by me. I use this module primarily for a Synapse database, and adding `--rsyncable` adds about 2% in size to the final file. So I would say it's a good trade-off.
