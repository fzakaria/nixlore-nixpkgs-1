From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Wed, 30 Jul 2025 04:36:10 +0000
Message-ID: <417132.c3134824603@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3134824603
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming I bisected correctly, for some reason this breaks nix-shell for me, maybe I have an old version of Nix?
```
$  nix-shell -I nixpkgs=$(realpath .) -vp signal-desktop --run "signal-desktop"

$
$ nix-shell --version
nix-shell (Nix) 2.18.5

```
