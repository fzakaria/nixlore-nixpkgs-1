From: "sleepy-nols" <sleepy-nols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Mon, 23 Jun 2025 21:37:42 +0000
Message-ID: <418799.c2998018691@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-2998018691
X-GitHub-Login: sleepy-nols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, from which version did you upgrade from?

I've looked through the upstream commits of the version bump but found nothing related to permissions.

Im new to nix packaging so this could be completely wrong, but maybe did removing the shim or this esbuild in `pkgs/by-name/im/immich/package.nix` (https://github.com/NixOS/nixpkgs/commit/d2bb43f6c969e3c8b4d49c19aca105360dc807d8) causes these issues?
