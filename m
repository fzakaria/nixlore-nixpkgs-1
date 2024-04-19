From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-power: init & add to Lomiri
Date: Fri, 19 Apr 2024 10:02:24 +0000
Message-ID: <305092.c2066244525@nixpkgs.nixlore.dev>
In-Reply-To: <305092@nixpkgs.nixlore.dev>
References: <305092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305092#issuecomment-2066244525
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error:
       … while setting up the build environment
       error: cannot pivot old root directory onto '/nix/store/lfx156d9bd3nxjss1zc6115h7d7lpxfm-builder.pl.drv.chroot/real-root': Invalid argument
```

Unsure what to make of that, let's try again:

@ofborg build ayatana-indicator-power ayatana-indicator-power.passthru.tests

Edit: Again?
