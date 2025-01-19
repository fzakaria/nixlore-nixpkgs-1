From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 19 Jan 2025 09:04:48 +0000
Message-ID: <369259.c2600768500@nixpkgs.nixlore.dev>
In-Reply-To: <369259@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#issuecomment-2600768500
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Oh yeah, the build fails because of #366359, I've been working on this with `doCheck = false` in hatch's package definition.
> 
> The fix (#371743) is currently in staging-next. Not sure how long until that'll be merged into master.

#371743 has finally made it to master :tada:
