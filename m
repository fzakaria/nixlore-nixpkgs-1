From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 16:00:51 +0000
Message-ID: <420923.c3016815268@nixpkgs.nixlore.dev>
In-Reply-To: <420923@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#issuecomment-3016815268
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check https://github.com/NixOS/nixpkgs/pull/350199 for an approach to use PATH instead of hard-linking dependency binary nix store paths into the NetworkManager binary.
