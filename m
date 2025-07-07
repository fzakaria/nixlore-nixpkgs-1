From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Mon, 07 Jul 2025 17:26:02 +0000
Message-ID: <423001.rc2190683693@nixpkgs.nixlore.dev>
In-Reply-To: <423001.rc2190109723@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev> <423001.rc2190109723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#discussion_r2190683693
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
> @@ -125,6 +125,8 @@ buildPythonPackage rec {
>      "test_state_with_invalid_yield"
>      # tries to run bun or npm
>      "test_output_system_info"
> +    # Comparison with magic string

I added a comment. There wasn't a published issue to link to.
