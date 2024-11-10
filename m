From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pressure-vessel does not detect pre-generated locales
Date: Sun, 10 Nov 2024 03:08:00 +0000
Message-ID: <354887.c2466562195@nixpkgs.nixlore.dev>
In-Reply-To: <354887@nixpkgs.nixlore.dev>
References: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887#issuecomment-2466562195
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, we're explicitly setting 

https://github.com/NixOS/nixpkgs/blob/e20360e289dacab745c92318e0a7bef0c50e05c3/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L90

Which in the container is just the default one which obviously doesn't have the locales of my system.

@abbradar introduced this all the way back in 3e395b71da1f99eb5ace8d99adb4b1f76424c3d6.
