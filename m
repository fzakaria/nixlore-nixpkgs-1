From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Sun, 14 Apr 2024 05:38:59 +0000
Message-ID: <303924.c2053916647@nixpkgs.nixlore.dev>
In-Reply-To: <303924@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#issuecomment-2053916647
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow the standard commit & PR naming scheme of: `<package>: init at <version>`.

So for example, `tabby: init at <x.y.z>`

Additionally, new packages should **always** follow the by-name convention, and so the Nix file containing the derivation for Tabby should be put in `pkgs/by-name/ta/tabby/package.nix`.
