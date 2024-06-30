From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.create-cljs-project: init at 0.0.15
Date: Sun, 30 Jun 2024 15:23:58 +0000
Message-ID: <312080.c2198596942@nixpkgs.nixlore.dev>
In-Reply-To: <312080@nixpkgs.nixlore.dev>
References: <312080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312080#issuecomment-2198596942
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this use [buildNpmPackage](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage) instead of being added to the nodePackages set?

Thanks for the suggestion! I'm open to using buildNpmPackage. Did you suggest this because node-packages.nix tends to cause conflicts? Just want to make sure I understand the reasoning.
