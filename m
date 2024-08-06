From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cano: 0.1.0-alpha -> 0.2.0-alpha, modernize
Date: Tue, 06 Aug 2024 22:38:22 +0000
Message-ID: <332828.c2272276879@nixpkgs.nixlore.dev>
In-Reply-To: <332828@nixpkgs.nixlore.dev>
References: <332828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332828#issuecomment-2272276879
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an error running `cano --help`.
```
[clevor@clevor-laptop-nixos:/tmp/clevor]$ nix shell github:Sigmanificient/nixpkgs/cano#legacyPackages.x86_64-linux.cano
[clevor@clevor-laptop-nixos:/tmp/clevor]$ cano --help
Failed to open help page. Check for typos or if you installed cano properly.
[clevor@clevor-laptop-nixos:/tmp/clevor]$
```
