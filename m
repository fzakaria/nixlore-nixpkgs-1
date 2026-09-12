From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: add opt-in argument to include `rust-src` component in `pkgs.rustc`
Date: Sat, 12 Sep 2026 14:48:46 +0000
Message-ID: <393680.c5646613383@nixpkgs.nixlore.dev>
In-Reply-To: <393680@nixpkgs.nixlore.dev>
References: <393680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393680#issuecomment-5646613383
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to get workarounds for the sysroot / rust-src issues workably sorted out for building for esp32c3 and avr: described in greater length at <https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-5646605345>.
