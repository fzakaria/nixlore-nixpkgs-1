From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drbd-utils
Date: Mon, 01 Jan 2024 22:57:35 +0000
Message-ID: <277921.c1873514718@nixpkgs.nixlore.dev>
In-Reply-To: <277921@nixpkgs.nixlore.dev>
References: <277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277921#issuecomment-1873514718
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh ./configure --help
```
works properly within nix-build. Is something wrong with the bash version `5.2-p21` in the master branch compared with `5.2.15` used for `23.11`?
