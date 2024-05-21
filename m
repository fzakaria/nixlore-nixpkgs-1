From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Tue, 21 May 2024 00:44:13 +0000
Message-ID: <313173.rc1607439023@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607418619@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607418619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607439023
X-GitHub-Login: chiroptical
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

I also started a 🧵 there on updating the latest version to gather feedback.
