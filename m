From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 17:10:43 +0000
Message-ID: <313152.c2131364192@nixpkgs.nixlore.dev>
In-Reply-To: <313152@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#issuecomment-2131364192
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Any idea on how to make this work with finalAttrs?
E.g.
```nix
jd-cli.overrideMavenAttrs (finalAttrs: old: rec {
...
```
