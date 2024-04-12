From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Fri, 12 Apr 2024 13:13:44 +0000
Message-ID: <293817.rc1562534849@nixpkgs.nixlore.dev>
In-Reply-To: <293817.patch.05b36f060da2@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.patch.05b36f060da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1562534849
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -993,6 +993,7 @@ in {
>    xterm = handleTest ./xterm.nix {};
>    xxh = handleTest ./xxh.nix {};
>    yabar = handleTest ./yabar.nix {};
> +  your_spotify = handleTest ./your_spotify.nix {};

nixos tests should be in its own commit.
