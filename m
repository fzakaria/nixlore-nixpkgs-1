From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Wed, 25 Sep 2024 07:20:29 +0000
Message-ID: <344251.c2373256861@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2373256861
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > IIRC ofborg will now complain about any usages of the package.
> 
> This sounds bad, but I don't understand what it means exactly.

Turns out to be the case:

```
nix-env did not evaluate cleanly:
 ["trace: evaluation warning: `nexusmods-app` is currently in an unstable and experimental state.",
```

https://gist.github.com/GrahamcOfBorg/965b4e3eceb6437594d6aed04786f3ed

I'll close this for now, it seems the consensus is we don't really want to do this.
