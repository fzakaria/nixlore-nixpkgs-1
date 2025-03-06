From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Thu, 06 Mar 2025 12:43:46 +0000
Message-ID: <385366.c2703744735@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2703744735
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this problem. I have `ssl-cert-file = /etc/ssl/certs/ca-certificates.crt` in `nix show-config`. This file is link to `/nix/store/lnc21zixng70rldally31dhc1lq1zyhm-ca-certificates.crt`. It seems this value was set by [determinate installer](https://github.com/DeterminateSystems/nix-installer/blob/f4755242c21bc91a17a3a928b139a90efcdae694/src/action/base/setup_default_profile.rs#L132).
