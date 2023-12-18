From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Mon, 18 Dec 2023 15:38:58 +0000
Message-ID: <266260.c1860841406@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1860841406
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam suddenly broke for me too... it had no problem 2 days ago.
I tried `rm -rf ~/.steam ~/.steampath ~/.steampid ~/.local/share/Steam`, but no luck.
https://fars.ee/ExAg
```
~ > nixos-version --json
{"nixosVersion":"24.05.20231211.a9bf124","nixpkgsRevision":"a9bf124c46ef298113270b1f84a164865987a91c"}

~ > nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4-zen1, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
