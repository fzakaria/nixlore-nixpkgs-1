From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Thu, 15 Aug 2024 17:15:08 +0000
Message-ID: <327009.c2291753770@nixpkgs.nixlore.dev>
In-Reply-To: <327009@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#issuecomment-2291753770
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still failing formatting despite the tool not showing any change. Any ideas? Thanks
```
❯ nix-shell -p nixfmt --command 'nixfmt pkgs/by-name/lz/lz4json/package.nix'
❯ git status
On branch master
nothing to commit, working tree clean
```
