From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv: 0.4.11 -> 0.4.16
Date: Wed, 25 Sep 2024 21:57:25 +0000
Message-ID: <344513.c2375335571@nixpkgs.nixlore.dev>
In-Reply-To: <344513@nixpkgs.nixlore.dev>
References: <344513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344513#issuecomment-2375335571
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build this since all of uv's crates require Rust v1.81, and the update for that is still in staging (https://github.com/NixOS/nixpkgs/pull/339854).

Result of `nixpkgs-review pr 344513` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- hatch
- hatch.dist
- python311Packages.uv
- python311Packages.uv.dist
- uv (python312Packages.uv)
- uv.dist (python312Packages.uv.dist)
```
uv>   bytecheck@0.8.0 requires rustc 1.81
uv>   bytecheck_derive@0.8.0 requires rustc 1.81
uv>   cache-key@0.0.1 requires rustc 1.81
uv>   distribution-filename@0.0.1 requires rustc 1.81
uv>   distribution-types@0.0.1 requires rustc 1.81
uv>   install-wheel-rs@0.0.1 requires rustc 1.81
uv>   once-map@0.0.1 requires rustc 1.81
uv>   pep440_rs@0.6.0 requires rustc 1.81
uv>   pep508_rs@0.6.0 requires rustc 1.81
uv>   platform-tags@0.0.1 requires rustc 1.81
uv>   ptr_meta@0.3.0 requires rustc 1.81
uv>   ptr_meta_derive@0.3.0 requires rustc 1.81
uv>   pypi-types@0.0.1 requires rustc 1.81
uv>   rancor@0.1.0 requires rustc 1.81
uv>   requirements-txt@0.0.1 requires rustc 1.81
uv>   rkyv@0.8.8 requires rustc 1.81
uv>   rkyv_derive@0.8.8 requires rustc 1.81
uv>   uv@0.4.16 requires rustc 1.81
uv>   uv@0.4.16 requires rustc 1.81
uv>   uv-build@0.0.1 requires rustc 1.81
uv>   uv-cache@0.0.1 requires rustc 1.81
uv>   uv-cache-info@0.0.1 requires rustc 1.81
uv>   uv-cli@0.0.1 requires rustc 1.81
uv>   uv-cli@0.0.1 requires rustc 1.81
uv>   uv-cli@0.0.1 requires rustc 1.81
uv>   uv-configuration@0.0.1 requires rustc 1.8
uv>   uv-dispatch@0.0.1 requires rustc 1.81
uv>   uv-distribution@0.0.1 requires rustc 1.81
uv>   uv-extract@0.0.1 requires rustc 1.81
uv>   uv-fs@0.0.1 requires rustc 1.81
uv>   uv-git@0.0.1 requires rustc 1.81
uv>   uv-installer@0.0.1 requires rustc 1.81
uv>   uv-metadata@0.1.0 requires rustc 1.81
uv>   uv-options-metadata@0.0.1 requires rustc 1.81
uv>   uv-publish@0.1.0 requires rustc 1.81
uv>   uv-python@0.0.1 requires rustc 1.81
uv>   uv-requirements@0.1.0 requires rustc 1.81
uv>   uv-resolver@0.0.1 requires rustc 1.81
uv>   uv-settings@0.0.1 requires rustc 1.81
uv>   uv-state@0.0.1 requires rustc 1.81
uv>   uv-tool@0.0.1 requires rustc 1.81
uv>   uv-types@0.0.1 requires rustc 1.81
uv>   uv-version@0.4.16 requires rustc 1.81
uv>   uv-virtualenv@0.0.4 requires rustc 1.81
uv>   uv-warnings@0.0.1 requires rustc 1.81
uv>   uv-workspace@0.0.1 requires rustc 1.81
```
