From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Sat, 09 Nov 2024 17:31:19 +0000
Message-ID: <354811.c2466306879@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2466306879
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python311Packages.dtw-python
- python311Packages.dtw-python.dist
- python312Packages.dtw-python
- python312Packages.dtw-python.dist
- routersploit
- routersploit.dist

  :white_check_mark: 52 packages built:

- conan
- conan.dist
- fichub-cli
- fichub-cli.dist
- home-assistant-component-tests.efergy
- home-assistant-component-tests.rainforest_raven
- picard
- picard.dist
- python311Packages.aioraven
- python311Packages.aioraven.dist
- python311Packages.bottleneck
- python311Packages.bottleneck.dist
- python311Packages.certbot-dns-inwx
- python311Packages.certbot-dns-inwx.dist
- python311Packages.iso4217
- python311Packages.iso4217.dist
- python311Packages.macaddress
- python311Packages.macaddress.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python311Packages.pyefergy
- python311Packages.pyefergy.dist
- python311Packages.qcodes
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist
- python311Packages.qcodes.dist
- python311Packages.recordlinkage
- python311Packages.recordlinkage.dist
- python311Packages.vapoursynth
- python311Packages.vapoursynth.dist
- python312Packages.aioraven
- python312Packages.aioraven.dist
- python312Packages.bottleneck
- python312Packages.bottleneck.dist
- python312Packages.certbot-dns-inwx
- python312Packages.certbot-dns-inwx.dist
- python312Packages.iso4217
- python312Packages.iso4217.dist
- python312Packages.macaddress
- python312Packages.macaddress.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python312Packages.pyefergy
- python312Packages.pyefergy.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.recordlinkage
- python312Packages.recordlinkage.dist
- python312Packages.vapoursynth
- python312Packages.vapoursynth.dist

---

The failing packages are currently failing on master as well.
