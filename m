From: "EQuioMaX" <EQuioMaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau Gsp loading freezes system
Date: Sun, 03 Mar 2024 11:41:51 +0000
Message-ID: <292860.c1975131978@nixpkgs.nixlore.dev>
In-Reply-To: <292860@nixpkgs.nixlore.dev>
References: <292860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292860#issuecomment-1975131978
X-GitHub-Login: EQuioMaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue, I have a 5800HS with an RTX 3060 Max-Q. The proprietary driver specialisation works fine, but loading GSP with nouveau gives me a black screen when SDDM should start.
```
ν ❯ nix run nixpkgs#nix-info -- -m
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
