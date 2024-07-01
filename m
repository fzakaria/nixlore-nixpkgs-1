From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.abjad: fix build
Date: Mon, 01 Jul 2024 22:41:44 +0000
Message-ID: <311252.rc1661606616@nixpkgs.nixlore.dev>
In-Reply-To: <311252.rc1661593680@nixpkgs.nixlore.dev>
References: <311252@nixpkgs.nixlore.dev> <311252.rc1661593680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311252#discussion_r1661606616
X-GitHub-Login: davisrichard437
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

Even if it's specified that way in the [code conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax) section of the contributing page?
