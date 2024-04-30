From: "PrimaMateria" <PrimaMateria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Tue, 30 Apr 2024 21:45:59 +0000
Message-ID: <306091.c2087445863@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#issuecomment-2087445863
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imadnyc I have added nix-update-script and run following:

```
$ nix-shell maintainers/scripts/update.nix --argstr package mockoon
this derivation will be built:
  /nix/store/2ifkiymixwwpwm34s28c7hnlvlxmllwj-packages.json.drv
building '/nix/store/2ifkiymixwwpwm34s28c7hnlvlxmllwj-packages.json.drv'...

Going to be running update for following packages:
 - mockoon-8.0.0

Press Enter key to continue...

Running update for:
 - mockoon-8.0.0: UPDATING ...
 - mockoon-8.0.0: DONE.

Packages updated!
```

But nothing happened. At this moment, the latest is 8.1.1. The [repository](https://github.com/mockoon/mockoon) uses tags. Can it be that it doesn't work because `appimageTools.wrapType2` is used?
