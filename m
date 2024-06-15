From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hn-text: init at 0.1.4
Date: Sat, 15 Jun 2024 18:09:45 +0000
Message-ID: <316883.c2170462018@nixpkgs.nixlore.dev>
In-Reply-To: <316883@nixpkgs.nixlore.dev>
References: <316883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316883#issuecomment-2170462018
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for adding it @Guanran928 . I would like to add it to hn-text readme that it can be installed via nix with something like:
>
> **nix-env -iA nixpkgs.hn-text**
>
> Can you confirm this is correct? (Im not familiar with Nix, but found the command from another project :) )

This is not quite right, most nix users will want to add it to their environment through configuration files, whether that be nixos, nix-darwin or home-manager. Most users will already know this though, so `nix-env -iA nixpkgs.hn-text` is probably fine. But for correctness sake you could add "or add it to your configuration files", or similar.
