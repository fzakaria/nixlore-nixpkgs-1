From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix build for rust v1.75
Date: Thu, 18 Jan 2024 08:26:39 +0000
Message-ID: <281023.c1898011776@nixpkgs.nixlore.dev>
In-Reply-To: <281023@nixpkgs.nixlore.dev>
References: <281023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281023#issuecomment-1898011776
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. I guess I'd assumed the rust changes wouldn't have gone to stable, but...the kanidm build is indeed failing there.

Is it?

```
[kranzes@pongo ~]$ hydra-check kanidm  --channel 23.11
Build Status for nixpkgs.kanidm.x86_64-linux on 23.11
✔ kanidm-1.1.0-rc.15 from 2023-11-29 - https://hydra.nixos.org/build/242720701
```
