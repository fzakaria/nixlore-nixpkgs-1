From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Sun, 22 Dec 2024 16:22:05 +0000
Message-ID: <332319.c2558508542@nixpkgs.nixlore.dev>
In-Reply-To: <332319@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#issuecomment-2558508542
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to replace that by
```
extraCreateArgs=(--exclude-caches)
```
