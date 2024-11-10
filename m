From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: remove stdenv.cc.cc from runtimeDeps
Date: Sun, 10 Nov 2024 22:06:37 +0000
Message-ID: <354924.c2466954121@nixpkgs.nixlore.dev>
In-Reply-To: <354924@nixpkgs.nixlore.dev>
References: <354924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354924#issuecomment-2466954121
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screen share works for me on Hyprland.

I really can't see how that could ever depend on a C compiler. Remember, we're talking about the compiler here, not its lib. The compiler lib is still in the RUNPATH beofre and after if you take a look at `objdump -x`.
