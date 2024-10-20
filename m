From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] [Backport release-24.05] Update open-webui to 0.3.12
Date: Sun, 20 Oct 2024 05:34:10 +0000
Message-ID: <332915.c2424608820@nixpkgs.nixlore.dev>
In-Reply-To: <332915@nixpkgs.nixlore.dev>
References: <332915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332915#issuecomment-2424608820
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Started getting a [build failure](https://github.com/NixOS/nixpkgs/issues/349432) after this got merged.

Are you sure? it seems to build fine on `release-24.05`

```sh
# On `x86_64-linux`
❯ nix build github:nixos/nixpkgs/release-24.05#python3Packages.pyreqwest-impersonate --no-link --print-out-paths
/nix/store/8a0xq27sg3x40xhkw6zsca7gfd63610i-python3.11-pyreqwest-impersonate-0.4.9
```
