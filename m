From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make nix.settings.system-features default mergeable again
Date: Sun, 09 Mar 2025 03:53:49 +0000
Message-ID: <383052.c2708656212@nixpkgs.nixlore.dev>
In-Reply-To: <383052@nixpkgs.nixlore.dev>
References: <383052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383052#issuecomment-2708656212
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so sorry. Idk what i was on 😭

I was testing to see whether or not this change fixed the #380601 

the correct command should have been 
```
$ nix eval .#nixosConfigurations.ymir.config.nix.settings.system-features
```

And this PR fixes it. You are awesome. Thank you so much
