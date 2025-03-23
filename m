From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xrdp: use --replace-fail with substituteInPlace
Date: Sun, 23 Mar 2025 18:48:32 +0000
Message-ID: <392206.c2746362885@nixpkgs.nixlore.dev>
In-Reply-To: <392206@nixpkgs.nixlore.dev>
References: <392206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392206#issuecomment-2746362885
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Hi!
I have this issue now
```
note: keeping build directory '/tmp/nix-build-xrdp.conf.drv-0/build'
error: builder for '/nix/store/bklkiz5d53y95qby0r5pqd7srh2dd5zh-xrdp.conf.drv' failed with exit code 1;
       last 1 log lines:
       > substituteStream() in derivation xrdp.conf: ERROR: pattern EnableSyslog=1 doesn't match anything in file '/nix/store/ly8sl0fwhg2pc87f12k1wg6fqvpi28pi-xrdp.conf/sesman.ini'
       For full logs, run:
         nix log /nix/store/bklkiz5d53y95qby0r5pqd7srh2dd5zh-xrdp.conf.drv
error: 1 dependencies of derivation '/nix/store/m92j2n5y4g1hbpd4qafrfyv4z5pn13rs-unit-xrdp-sesman.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sm21qfxbyj0mdys57ddgxjmx4jkf02kq-unit-xrdp.service.drv' failed to build
```
