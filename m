From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 05:39:10 +0000
Message-ID: <358063.rc1853313896@nixpkgs.nixlore.dev>
In-Reply-To: <358063.rc1853308972@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev> <358063.rc1853308972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#discussion_r1853313896
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ./patches/002-test_no_such_selector.patch
> +    ./patches/003-test_struct_pickling.patch
> +    ./patches/004-test_assertPickleRoundTrips.patch
> +    ./patches/005-test_assert_opaque.patch
> +  ];
> +
> +  buildInputs = [
> +    darwin.libffi

It's specifically for Darwin (python to Objective-C bridge for the Apple SDK)
