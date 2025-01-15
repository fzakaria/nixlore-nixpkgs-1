From: "daniel-naegele" <daniel-naegele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Wed, 15 Jan 2025 20:21:16 +0000
Message-ID: <373785.c2593856784@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2593856784
X-GitHub-Login: daniel-naegele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the patch works and the auto extras are available, the desktop head unit is not usable as it is dynamically linked. Error message:
```
Could not start dynamically linked executable: ./desktop-head-unit
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

I understand, that I would have to use nix-ld, but I never used it or got it running. I would appreciate any help in getting this running in the aforementioned flake.nix or even in the androidenv package itself. But I'd understand if this is out of scope. 
Cheers
