From: "PoSayDone" <PoSayDone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.130.7 -> 0.131.6
Date: Thu, 18 Apr 2024 15:09:59 +0000
Message-ID: <304907.c2064164719@nixpkgs.nixlore.dev>
In-Reply-To: <304907@nixpkgs.nixlore.dev>
References: <304907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304907#issuecomment-2064164719
X-GitHub-Login: PoSayDone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about binaries downloaded by zed itself? should they not work for now? I have an error about nix-ld not being configured, but it is configured and manually running the binaries works.

error:
```
stderr: "cannot execute /home/posaydone/.config/zed/node/node-v18.15.0-linux-x64/bin/node: You are trying to run an unpatched binary on nixos, but you have not configured NIX_LD or NIX_LD_x86_64-linux. See https://github.com/Mic92/nix-ld for more details\n"
```
