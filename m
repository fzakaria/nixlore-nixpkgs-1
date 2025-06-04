From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tetrd: program missing
Date: Wed, 04 Jun 2025 07:27:30 +0000
Message-ID: <394361.c2938921643@nixpkgs.nixlore.dev>
In-Reply-To: <394361@nixpkgs.nixlore.dev>
References: <394361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394361#issuecomment-2938921643
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just add this
```bash
mkdir -p $out/bin
ln -s $out/opt/Tetrd/tetrd $out/bin/tetrd
```
To the `installPhase` ?
It makes the executable accessible from path

I can open a PR if somebody wants this fix applied
