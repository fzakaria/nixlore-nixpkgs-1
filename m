From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Mon, 05 Feb 2024 09:09:46 +0000
Message-ID: <284804.rc1477867276@nixpkgs.nixlore.dev>
In-Reply-To: <284804.rc1477855919@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev> <284804.rc1477855919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1477867276
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/tdlib.nix b/pkgs/by-name/pa/paper-plane/tdlib.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [ gperf openssl readline zlib ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  # https://github.com/tdlib/td/issues/1974
> +  postPatch = ''
> +    substituteInPlace CMake/GeneratePkgConfig.cmake \
> +      --replace 'function(generate_pkgconfig' \

It's just an old revision of tdlib copied from git history, don't expect too much from it
