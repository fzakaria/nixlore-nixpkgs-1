From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: fix on Darwin
Date: Fri, 17 Jan 2025 07:57:26 +0000
Message-ID: <374177.c2597639541@nixpkgs.nixlore.dev>
In-Reply-To: <374177@nixpkgs.nixlore.dev>
References: <374177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374177#issuecomment-2597639541
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build successfully tested on Darwin:

```
nix-build --argstr system aarch64-darwin -A libspatialindex
nix-build --argstr system aarch64-darwin -A python3Packages.rtree
```

Looks good. Thanks !
