From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-small: remove minimal installer ISOs
Date: Mon, 02 Sep 2024 13:57:07 +0000
Message-ID: <338433.c2324821531@nixpkgs.nixlore.dev>
In-Reply-To: <338433@nixpkgs.nixlore.dev>
References: <338433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338433#issuecomment-2324821531
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except those don’t work on `aarch64-linux` because they use legacy BIOS 🫠

Added `nixos.tests.installer.simpleUefiSystemdBoot` as a reasonable proxy for the contents of the installation ISO which does build on `aarch64-linux`.
