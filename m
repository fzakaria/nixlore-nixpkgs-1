From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 17:47:56 +0000
Message-ID: <420923.c3016913889@nixpkgs.nixlore.dev>
In-Reply-To: <420923@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#issuecomment-3016913889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check #350199 for an approach to use PATH instead of hard-linking dependency binary nix store paths into the NetworkManager binary.

Thanks. We've looked into that and don't fully agree with the approach and the patching scope. I would prefer if we went with #421042 for now.
