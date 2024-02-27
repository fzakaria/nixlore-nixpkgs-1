From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Tue, 27 Feb 2024 22:51:08 +0000
Message-ID: <282377.c1967828934@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1967828934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem and approach as @philiptaron 

```
etc> lrwxrwxrwx 1 nobody nogroup 96 Jan  1  1970 /nix/store/mgkri4plra7x8q10804xvqq3lajq7mmy-etc/etc/pipewire/pipewire.conf.d -> /nix/store/mswjy74qarhfhwl057jp1p3h8mhfag6s-pipewire-extra-config/share/pipewire/pipewire.conf.d
etc> ln: failed to create symbolic link '/nix/store/mgkri4plra7x8q10804xvqq3lajq7mmy-etc/etc/pipewire/pipewire.conf.d/zeroconf.conf': Permission denied
```

This definitely needs improvement before stable, it is very hard to find the root cause of this without advanced NixOS knowledge.
