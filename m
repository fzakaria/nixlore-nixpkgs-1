From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.abjad: fix build
Date: Wed, 10 Jul 2024 15:51:11 +0000
Message-ID: <311252.rc1672558651@nixpkgs.nixlore.dev>
In-Reply-To: <311252.rc1661593680@nixpkgs.nixlore.dev>
References: <311252@nixpkgs.nixlore.dev> <311252.rc1661593680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311252#discussion_r1672558651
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

@natsukium reverted!
