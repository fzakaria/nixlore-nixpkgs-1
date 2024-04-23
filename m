From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lesspipe: cross-compilation regressed
Date: Tue, 23 Apr 2024 03:41:26 +0000
Message-ID: <295072.c2071350473@nixpkgs.nixlore.dev>
In-Reply-To: <295072@nixpkgs.nixlore.dev>
References: <295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295072#issuecomment-2071350473
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked today, `pkgsCross.aarch64-multiplatform.xdg-utils` built fine on `nixos-unstable` 6143fc5eeb9c4f00163267708e26191d1e918932.

Assumed fixed.

@abathur: if the issue you have "tracked in" still needs to be solved on Nixpkgs's side, would it be too much to ask you to open a new issue detailing this one in details? Thanks!
