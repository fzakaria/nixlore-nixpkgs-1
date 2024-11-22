From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -iA nixpkgs.bash (and other pkgs) fails with `error: this derivation has bad 'meta.outputsToInstall'`
Date: Fri, 22 Nov 2024 08:28:12 +0000
Message-ID: <358088.c2493162577@nixpkgs.nixlore.dev>
In-Reply-To: <358088@nixpkgs.nixlore.dev>
References: <358088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358088#issuecomment-2493162577
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed `.local/state/profiles` and then `nix-env` started working fine.
