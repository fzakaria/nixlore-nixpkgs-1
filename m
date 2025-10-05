From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espup installed rust toolchains unusable: Could not start dynamically linked executable
Date: Sun, 05 Oct 2025 12:18:44 +0000
Message-ID: <372653.c3369019579@nixpkgs.nixlore.dev>
In-Reply-To: <372653@nixpkgs.nixlore.dev>
References: <372653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372653#issuecomment-3369019579
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> espup downloads binaries when you run espup install, so it is not handled by this nix package.

FWIW rustup does the same. It just is made to [patch the binaries it downloads](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch) during installation. Wouldn't be too out of place to have espup do the same.
