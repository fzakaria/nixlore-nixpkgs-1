From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java-bin: init at 1.70.0
Date: Sun, 16 Feb 2025 22:29:11 +0000
Message-ID: <380567.rc1957429920@nixpkgs.nixlore.dev>
In-Reply-To: <380567.r2619734351@nixpkgs.nixlore.dev>
References: <380567@nixpkgs.nixlore.dev> <380567.r2619734351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380567#discussion_r1957429920
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java-bin/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +  ];
> +
> +  installPhase = with finalAttrs; ''

is the with really necessary?
