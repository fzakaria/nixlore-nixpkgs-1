From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Sat, 29 Mar 2025 11:24:49 +0000
Message-ID: <383451.rc2019778291@nixpkgs.nixlore.dev>
In-Reply-To: <383451.rc2019429303@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.rc2019429303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2019778291
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    lzip
> +    patch
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    bubblewrap
> +  ];
> +

OK, so I worked on this some more last night, but after adding more packages to `nativeCheckInputs` for the tests to pass, I ran into an error that I'm not sure how to resolve.
