From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild(-ng): --upgrade doesn't respect --sudo/--use-remote-sudo
Date: Sun, 13 Jul 2025 10:52:17 +0000
Message-ID: <424749.c3066966403@nixpkgs.nixlore.dev>
In-Reply-To: <424749@nixpkgs.nixlore.dev>
References: <424749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424749#issuecomment-3066966403
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I forgot about `NIX_PATH`. It is indeed the only thing that seems wrong is the `nix-channel --update` that needs to run as `sudo`. Let me test this in a VM and if it works I will open a PR.
