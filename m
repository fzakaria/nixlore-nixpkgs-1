From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Mon, 27 Jan 2025 05:48:28 +0000
Message-ID: <373685.c2614896009@nixpkgs.nixlore.dev>
In-Reply-To: <373685@nixpkgs.nixlore.dev>
References: <373685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2614896009
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the `aarch64-unknown-linux-gnu-` prefix for `objdump` and `objcopy` fails on aarch64-native compilation.

It was not meant to be a final solution, but just checking if that's the only issue breaking the build.
