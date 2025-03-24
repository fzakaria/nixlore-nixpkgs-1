From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vampire: 4.6.1 -> 4.9
Date: Mon, 24 Mar 2025 22:55:02 +0000
Message-ID: <388482.rc2011032451@nixpkgs.nixlore.dev>
In-Reply-To: <388482.patch.9ee92a821d61@nixpkgs.nixlore.dev>
References: <388482@nixpkgs.nixlore.dev> <388482.patch.9ee92a821d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388482#discussion_r2011032451
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/vampire/default.nix b/pkgs/applications/science/logic/vampire/default.nix
> @@ -29,41 +28,34 @@ stdenv.mkDerivation rec {
> [...]
> -    # https://github.com/vprover/vampire/pull/55
> -    (fetchpatch {
> -      name = "fix-wait-any.patch";
> -      url = "https://github.com/vprover/vampire/commit/6da10eabb333aec54cdf13833ea33cb851159543.patch";
> -      sha256 = "1pwfpwpl23bqsgkmmvw6bnniyvp5j9v8l3z9s9pllfabnfcrcz9l";
> -    })
> -  ];
> -

What's the story behind these non-merged patches? Are they obsoleted?
