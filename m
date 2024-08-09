From: "gkze" <gkze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Fri, 09 Aug 2024 04:31:48 +0000
Message-ID: <330889.c2277133102@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2277133102
X-GitHub-Login: gkze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I just grabbed this commit and it's not launching for me still, I cleared out all directories too (`~/.swt`, `~/.eclipse`, `~/.local/share/DBeaverData`). Using it like this
```nix
    dbeaver-next.url = "github:NixOS/nixpkgs/cbe511af766109cfedf2aa2d5076dba3b269336c";
```
and
```nix
          inputs.dbeaver-next.legacyPackages.${hostPlatform}.pkgs.dbeaver-bin
```
