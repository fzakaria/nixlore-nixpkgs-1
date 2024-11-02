From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fpc` in a derivation bypasses the linker wrapper on macOS when `sandbox = false`, resulting in link errors
Date: Sat, 02 Nov 2024 10:09:22 +0000
Message-ID: <352655.c2452942921@nixpkgs.nixlore.dev>
In-Reply-To: <352655@nixpkgs.nixlore.dev>
References: <352655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352655#issuecomment-2452942921
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one question could be whether there are any other tools called where bypassing could be a problem, and then indeed a wrapper could be added (I guess as a separate package to follow other toolchain wrapping?)
