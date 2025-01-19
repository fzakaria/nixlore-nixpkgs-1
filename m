From: "TimoKraenzle" <TimoKraenzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 7.37.0 -> 7.38.0; signal-desktop(darwin): 7.37.0 -> 7.38.0
Date: Sun, 19 Jan 2025 10:44:59 +0000
Message-ID: <374149.c2600805187@nixpkgs.nixlore.dev>
In-Reply-To: <374149@nixpkgs.nixlore.dev>
References: <374149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374149#issuecomment-2600805187
X-GitHub-Login: TimoKraenzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You got the wrong hash on darwin, it's supposed to be `sha256-bSpiK8Q5A0q4fUuVmLBaEjlVB7fXOcSHo5epelgHPA0=`.

When building I get the following error message:
`building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/iyqbymap4i418idz0dss0qbsb2ak9587-signal-desktop-mac-universal-7.38.0.dmg.drv':
         specified: sha256-C5wzKhJcH2FJQJk5u2FGBrGDbezHBIIIUMkkVV6T8S4=
            got:    sha256-bSpiK8Q5A0q4fUuVmLBaEjlVB7fXOcSHo5epelgHPA0=
error: 1 dependencies of derivation '/nix/store/73sv27dcdyarzw94715vdvfsz0aasy1q-signal-desktop-7.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21ja4y68ngpcfqrw54qynqs8a2w4z6yh-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9ia7av8zcc19zr6iz11156050g4zy7ks-darwin-system-25.05.87131f5.drv' failed to build`.
