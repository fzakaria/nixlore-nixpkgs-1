From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmenu: fix null deref crash
Date: Sat, 06 Apr 2024 22:22:33 +0000
Message-ID: <297075.c2041220246@nixpkgs.nixlore.dev>
In-Reply-To: <297075@nixpkgs.nixlore.dev>
References: <297075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297075#issuecomment-2041220246
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/g4fhs4p0yvfb9dkhannlhplx4066crxq-2856dddcac861ddf248143e66ba164d7aa05a0bb.patch.drv':
>          specified: sha256-KLY9EVvZ8n4eQma9swOSoOsdVMcTvSQB1gpU2uLdqRs=
>             got:    sha256-P7SEjMssA8unNAlrgrTHm0uW5pefjpupPb4s/u2fTAM=
> ```

hmm i'm not sure why the hash seemed to have changed but i just tested again and got the same hash you did so I updated it
