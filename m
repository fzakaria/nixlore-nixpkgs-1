From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.livestreamer{,-curses}: drop
Date: Tue, 05 Dec 2023 01:47:14 +0000
Message-ID: <267456.r1763768017@nixpkgs.nixlore.dev>
In-Reply-To: <267456@nixpkgs.nixlore.dev>
References: <267456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267456#pullrequestreview-1763768017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM -- tried to run packages and output / error message are as expected.
```
 > nix run github:NixOS/nixpkgs/2cae64e1cfb6a2a2eda5e36fb5d396b57df3ae58#python3Packages.livestreamer
[...]
error: 'livestreamer' has been removed, as it unmaintained. A currently maintained fork is 'streamlink'.
> nix run github:NixOS/nixpkgs/2cae64e1cfb6a2a2eda5e36fb5d396b57df3ae58#python3Packages.livestreamer-curses
[...]
error: 'livestreamer-curses' has been removed as it, and livestreamer itself are unmaintained.
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
