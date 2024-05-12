From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update to 0.2024.05.07.08.02.stable_02
Date: Sun, 12 May 2024 03:18:48 +0000
Message-ID: <310969.c2106102907@nixpkgs.nixlore.dev>
In-Reply-To: <310969@nixpkgs.nixlore.dev>
References: <310969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310969#issuecomment-2106102907
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duplicate of https://github.com/NixOS/nixpkgs/pull/308877

also note that the darwin version was updated and not the hash. to update, should use the update script:
```
nix-shell -I nixpkgs=. maintainers/scripts/update.nix --argstr path warp-terminal
```
