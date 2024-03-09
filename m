From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyspersecond: init at 8.9
Date: Sat, 09 Mar 2024 10:16:21 +0000
Message-ID: <281495.c1986816475@nixpkgs.nixlore.dev>
In-Reply-To: <281495@nixpkgs.nixlore.dev>
References: <281495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281495#issuecomment-1986816475
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ~I used canonicalize-jars-hook to fix the timestamps in the jar file.~
> > I used a built-in build flag inside gradle to have a deterministic timestamp in the jar file.
> 
> Cool! Do you think this can be generalized and used across nixpkgs?

I think we can, but mostly with manual patches.
See [this comment](https://github.com/NixOS/nixpkgs/issues/278518#issuecomment-1934535129) for every solution I could find to not have to use canonicalize-jars-hook.
