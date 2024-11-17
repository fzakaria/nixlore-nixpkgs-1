From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to find /usr/share/libdrm/amdgpu.ids
Date: Sun, 17 Nov 2024 22:52:05 +0000
Message-ID: <353227.c2481650712@nixpkgs.nixlore.dev>
In-Reply-To: <353227@nixpkgs.nixlore.dev>
References: <353227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353227#issuecomment-2481650712
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you build and run the result here?

```bash
export NIXPKGS_ALLOW_UNFREE=1
nix build github:detroyejr/nixpkgs/plex-libdrm-fix#plex-desktop --impure
result/bin/plex-desktop
```
