From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 4.109 -> 4.113
Date: Sun, 08 Jun 2025 07:21:46 +0000
Message-ID: <414562.c2953666536@nixpkgs.nixlore.dev>
In-Reply-To: <414562@nixpkgs.nixlore.dev>
References: <414562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414562#issuecomment-2953666536
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolmodin Thanks for the contribution. I can't recall why I removed myself as maintainer for svtplay-dl in particular, I still use it and do basic version updates as I get notifications. For some reason I haven't received a notification for this new version however so thanks for the update :-)

As for testing I usually try downloading something to verify that it basically works. For example for this release I did

``` console
$ nix build -f. -L svtplay-dl
…
$ ./result/bin/svtplay-dl -S https://www.svtplay.se/video/jGavXA9/kokvinnorna
…
```

and it worked well.

I agree about the passthrough script, maybe it is necessary to add it but it has worked without it previously, e.g. in https://github.com/NixOS/nixpkgs/pull/321926. I'll create a PR to add it…

Generally speaking maintaining a package like svtplay-dl is a very low work load.
