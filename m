From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.4.1 -> 1.4.2
Date: Sat, 03 May 2025 10:00:30 +0000
Message-ID: <403821.c2848549975@nixpkgs.nixlore.dev>
In-Reply-To: <403821@nixpkgs.nixlore.dev>
References: <403821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403821#issuecomment-2848549975
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine, but it looks like btop has a regression with this release, I'm not able to run it without passing the --force-utf flag:
```
$ /nix/store/w68kdbn6wcjab982q1z0w01k9shc88np-btop-1.4.2/bin/btop
ERROR: No UTF-8 locale detected!
Use --force-utf argument to force start if you're sure your terminal can handle it.
```

See https://github.com/aristocratos/btop/issues/1138
