From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: fix version output
Date: Tue, 17 Oct 2023 10:31:41 +0000
Message-ID: <261607.c1766135190@nixpkgs.nixlore.dev>
In-Reply-To: <261607@nixpkgs.nixlore.dev>
References: <261607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261607#issuecomment-1766135190
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix-shell -I 'nixpkgs=https://github.com/peterromfeldhk/nixpkgs/archive/4749fcf6a160fdf06863dc79821ffbed675bc3b9.tar.gz' -p vcluster --run 'vcluster version'
```
