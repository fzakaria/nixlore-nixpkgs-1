From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 11 May 2025 22:56:20 +0000
Message-ID: <404027.c2870265139@nixpkgs.nixlore.dev>
In-Reply-To: <404027@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#issuecomment-2870265139
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrashk @wolfgangwalther finally I got something to build without issues.

```shell
nix-build -A postgresql17Packages.omnigres
```
