From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped
Date: Tue, 01 Apr 2025 02:23:16 +0000
Message-ID: <394643.c2767886128@nixpkgs.nixlore.dev>
In-Reply-To: <394643@nixpkgs.nixlore.dev>
References: <394643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394643#issuecomment-2767886128
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MacPort reverted swiftc to swift: [macports/macports-ports@7682e1c](https://github.com/macports/macports-ports/commit/7682e1c5bdb9e0fdaf9d236333a1ce34e4eb8890)

Can confirm reverting this with `fetchpatch` works for me to build successfully as well, but not sure if another better option exists.
