From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] remove all `src = ./.` entries that unintentionally include their own `.nix` files
Date: Mon, 17 Jun 2024 22:35:00 +0000
Message-ID: <301014.c2174550309@nixpkgs.nixlore.dev>
In-Reply-To: <301014@nixpkgs.nixlore.dev>
References: <301014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301014#issuecomment-2174550309
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For [pkgs/tools/nix/nixos-option/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/nix/nixos-option/default.nix#L13), consider merging https://github.com/NixOS/nixpkgs/pull/313497 instead.
