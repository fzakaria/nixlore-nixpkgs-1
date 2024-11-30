From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugin-pijul: 0.1.4 -> 0.1.5
Date: Sat, 30 Nov 2024 20:22:09 +0000
Message-ID: <360005.c2509201505@nixpkgs.nixlore.dev>
In-Reply-To: <360005@nixpkgs.nixlore.dev>
References: <360005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360005#issuecomment-2509201505
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also send some code to your nest:
> 
> https://nest.pijul.com/dblsaiko/nix-plugin-pijul/discussions/6#e5201293-1975-4633-bb55-e47e60e1b4a1

Thanks!

> Those repo checks are broken here and in your repository. I assume this is some change in pijul that happened regardless of the nix version.

Yeah, that is https://nest.pijul.com/pijul/pijul/discussions/953. I don't think there's anything I can do about that.

> Also the build against `git = localRepoCheck nixVersions.git` is broken.

Yeah, I noticed, the version parser isn't expecting that version format. Fixing that right now!
