From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.22.0 -> 1.24.0 / libmbim: 1.30.0 -> 1.32.0
Date: Sat, 07 Jun 2025 11:39:09 +0000
Message-ID: <414699.c2952384989@nixpkgs.nixlore.dev>
In-Reply-To: <414699@nixpkgs.nixlore.dev>
References: <414699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414699#issuecomment-2952384989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the newly introduced [setup scripts](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/commit/04d826f563a497f2af0557982cdfae7586ca8efb), adding a NixOS module option like we do for [unlock scripts](https://github.com/NixOS/nixpkgs/blob/097c554d0c447c2b67cda9ca56ee9a47a57b6f58/nixos/modules/services/networking/modemmanager.nix#L30-L52) might be convenient but we can always add it later if someone wants it.
