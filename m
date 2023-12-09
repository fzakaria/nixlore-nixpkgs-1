From: "arathunku" <arathunku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.4.14 -> 1.4.16
Date: Sat, 09 Dec 2023 07:11:57 +0000
Message-ID: <261649.c1848278626@nixpkgs.nixlore.dev>
In-Reply-To: <261649@nixpkgs.nixlore.dev>
References: <261649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261649#issuecomment-1848278626
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this release is not present in cache, I'm running into electron building too which on my machine will take around 8 hours...

```
$ hydra-check obsidian --channel unstable
Build Status for nixpkgs.obsidian.x86_64-linux on unstable
✔ obsidian-0.14.2 from 2022-04-06 - https://hydra.nixos.org/build/172540821
$ hydra-check obsidian --channel 23.11
Build Status for nixpkgs.obsidian.x86_64-linux on 23.11
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
```

Anyone knows why it's missing?
