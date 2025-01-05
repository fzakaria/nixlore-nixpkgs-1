From: "manuelbb-upb" <manuelbb-upb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Sun, 05 Jan 2025 16:08:34 +0000
Message-ID: <369729.c2571674817@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2571674817
X-GitHub-Login: manuelbb-upb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed my flake input to most recent commit, 
```inputs.nixpkgs.url = "github:NixOS/nixpkgs/a6fcd60c8abca2b35abac3c4f4c36e2350d5d693";```
and get a build failure because of hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/dsnvjrp345jwy8d8yfb78s4wrbczyx14-source.drv':
         specified: sha256-2JHGNVKLJ5aJlcS0KCdegrTmj80utT5sfKO6XlG9blg=
            got:    sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=
```
