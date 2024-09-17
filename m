From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: unstable-2023-11-23 -> 0.2.4
Date: Tue, 17 Sep 2024 08:00:00 +0000
Message-ID: <342406.r2308701817@nixpkgs.nixlore.dev>
In-Reply-To: <342406@nixpkgs.nixlore.dev>
References: <342406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342406#pullrequestreview-2308701817
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

cargoHash should be updated as well:

```
error: hash mismatch in fixed-output derivation '/nix/store/a33qp9xm6lcbwh72l1c7dpng3r19xyfy-sshx-server-0.2.4-vendor.tar.gz.drv':
         specified: sha256-1GRWCMXsOzqvORgtwfuywV4wLyX3r4nURhM3Dl5V9Ss=
            got:    sha256-ySsTjNoI/nuz2qtZ4M2Fd9zy239+E61hUCq1r/ahgsA=
error: 1 dependencies of derivation '/nix/store/j97visavnnwh4y2n9r3211ipmz84kj75-sshx-server-0.2.4.drv' failed to build
```
