From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Tue, 21 May 2024 00:05:08 +0000
Message-ID: <313173.rc1607418619@nixpkgs.nixlore.dev>
In-Reply-To: <313173.patch.060707a02152@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.patch.060707a02152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607418619
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -50,14 +50,7 @@ in
> [...]
> -      wxGTK = wxGTK32;
> -      parallelBuild = true;
> -      autoconf = buildPackages.autoconf269;
> -      exdocSupport = true;
> -      exdoc = self.packages.erlang_26.ex_doc;
> -      inherit wxSupport systemdSupport;
> -    };
> +    erlang_27-rc3 = self.interpreters.erlang_27;

Commit: `erlang: erlang_27-rc3 -> erlang_27 `

> erlang_27-rc3 = self.interpreters.erlang_27;

This change does not make sense.

This commit should be bumping erlang tag. And not redefining what `erlang_27-rc3` package is.
