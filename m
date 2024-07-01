From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.abjad: fix build
Date: Mon, 01 Jul 2024 22:20:00 +0000
Message-ID: <311252.rc1661593680@nixpkgs.nixlore.dev>
In-Reply-To: <311252.patch.0cbf75c84e48@nixpkgs.nixlore.dev>
References: <311252@nixpkgs.nixlore.dev> <311252.patch.0cbf75c84e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311252#discussion_r1661593680
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +, fetchPypi
> +, ply
> +, roman
> +, uqbar
> +, pythonOlder
> +, pytestCheckHook
> +, lilypond
> +, typing-extensions

Can you please remove this reformatting, it's unnecessary
