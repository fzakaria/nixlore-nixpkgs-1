From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresqlBackup: add --rsyncable to compression programs
Date: Wed, 29 Nov 2023 21:33:54 +0000
Message-ID: <270126.c1832734416@nixpkgs.nixlore.dev>
In-Reply-To: <270126@nixpkgs.nixlore.dev>
References: <270126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270126#issuecomment-1832734416
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey hey, looks good to me. Honestly, I think it may be worth omitting the option and simply always adding `--rsyncable` for supported compression tools. Can always add it later, if somebody complains.
