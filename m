From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Many desktop entries for Krita & Okular
Date: Thu, 03 Jul 2025 20:22:02 +0000
Message-ID: <421790.c3033523879@nixpkgs.nixlore.dev>
In-Reply-To: <421790@nixpkgs.nixlore.dev>
References: <421790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421790#issuecomment-3033523879
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple `{okular,krita}*.desktop` files in the nix store is intentional. Could you share the output of `find /run/current-system/sw/ ~/.nix-profile/ ~/.local/ -maxdepth 3 -name 'org.kde.krita.desktop'` and `echo $XDG_DATA_DIRS | tr : '\n'`?
