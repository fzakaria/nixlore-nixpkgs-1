From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.abjad: fix build
Date: Tue, 02 Jul 2024 01:16:56 +0000
Message-ID: <311252.rc1661688341@nixpkgs.nixlore.dev>
In-Reply-To: <311252.rc1661593680@nixpkgs.nixlore.dev>
References: <311252@nixpkgs.nixlore.dev> <311252.rc1661593680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311252#discussion_r1661688341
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

Oh I didn't notice that bit, if you want to keep it please put the change in another commit. Also please change the PR title to something like `abjad: fix build`.
