From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] systemd: 254.3 -> 254.6
Date: Thu, 23 Nov 2023 09:47:05 +0000
Message-ID: <268917.c1824085153@nixpkgs.nixlore.dev>
In-Reply-To: <268917@nixpkgs.nixlore.dev>
References: <268917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268917#issuecomment-1824085153
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broken check seems unrelated:

```
Run echo "Fetching latest version of channel $channel"
Fetching latest version of channel nixos-23.11
warning: Nix search path entry 'channel:nixos-23.11' cannot be downloaded, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
Error: Process completed with exit code 1.
```
