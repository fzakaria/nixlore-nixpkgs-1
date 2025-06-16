From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Mon, 16 Jun 2025 17:37:10 +0000
Message-ID: <414495.c2977470924@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2977470924
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @YievCkim what commit of nixpkgs are you on? Make sure you are using one which includes this PR

Hello @miniBill How can I check that ? I have upgraded my packages just after seen this PR five minutes ago. I follow the channels of last release (2025-05) :


```
$ sudo nix-channel --list
[sudo] password for mik: 
home-manager https://github.com/nix-community/home-manager/archive/release-25.05.tar.gz
nixos https://channels.nixos.org/nixos-25.05
nixos-unstable https://channels.nixos.org/nixos-unstable
```
I usually upgrade my packages with:
```
nixos-rebuild switch --upgrade
```

Is there something to do ?
