From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Wed, 21 May 2025 15:33:45 +0000
Message-ID: <409458.c2898396477@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#issuecomment-2898396477
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

todo: move to ` pkgs/by-name/wo/wordfence-cli/package.nix`

>- Attribute `pkgs.wordfence-cli` is a new top-level package using `pkgs.callPackage ./pkgs/tools/security/wordfence-cli { /* ... */ }`.
  Please define it in pkgs/by-name/wo/wordfence-cli/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.
