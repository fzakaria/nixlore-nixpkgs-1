From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Wed, 21 Feb 2024 18:08:27 +0000
Message-ID: <283083.c1957571689@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1957571689
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build from `nixos-unstable` via a flake. I fetched the remote and did

```
git branch origin/nixos-unstable --contains 1b96455bea2a7a4580921b227c15a2d2e7bc108a
```

To confirm that the fix is there.

UPDATE:

Actually I was wrong, the branch I use is `nixpkgs-unstable` and that one does not yet contain the fix. Sorry for a false alarm.
