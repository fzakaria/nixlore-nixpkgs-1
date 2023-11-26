From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Sun, 26 Nov 2023 21:39:30 +0000
Message-ID: <270266.rc1405481673@nixpkgs.nixlore.dev>
In-Reply-To: <270266.patch.2b122abc4060@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev> <270266.patch.2b122abc4060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#discussion_r1405481673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix

This will break ibus IME integration in GTK 2 apps.
