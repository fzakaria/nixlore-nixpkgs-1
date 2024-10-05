From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv improper escaped -rpath in NIX_LDFLAGS causes linking failure in flake devShell
Date: Sat, 05 Oct 2024 06:16:56 +0000
Message-ID: <324108.c2394946551@nixpkgs.nixlore.dev>
In-Reply-To: <324108@nixpkgs.nixlore.dev>
References: <324108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324108#issuecomment-2394946551
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commas are probably even worse as `-Wl,` compiler option uses it as a separator to pass spaces to the linker.
