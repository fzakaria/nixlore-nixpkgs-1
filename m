From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] menulibre: add passthru.updateScript, 2.2.3 -> 2.4.0
Date: Wed, 28 Feb 2024 02:58:56 +0000
Message-ID: <291945.c1968101204@nixpkgs.nixlore.dev>
In-Reply-To: <291945@nixpkgs.nixlore.dev>
References: <291945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291945#issuecomment-1968101204
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 

```sh
# Checkout the branch
nix-shell -p gh --run 'gh pr checkout https://github.com/NixOS/nixpkgs/pull/291945'
# Revert the update
git reset --hard HEAD~
# Run update script (as run by r-ryantm)
nix-shell -p nix-update --run 'nix-update -u menulibre'
```
