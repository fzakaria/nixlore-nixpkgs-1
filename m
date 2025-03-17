From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: init at 2024.02.17
Date: Mon, 17 Mar 2025 21:35:13 +0000
Message-ID: <390772.rc1999707981@nixpkgs.nixlore.dev>
In-Reply-To: <390772.patch.6bb007e03c71@nixpkgs.nixlore.dev>
References: <390772@nixpkgs.nixlore.dev> <390772.patch.6bb007e03c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390772#discussion_r1999707981
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yn/ynetd/package.nix b/pkgs/by-name/yn/ynetd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://yx7.cc/code/ynetd/ynetd-2024.02.17.tar.xz";
> +    hash = "sha256-7gioQ0r0LlUftIWKRwTqeZQl0GtskcRKaEE5z6A0S24=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin/
> +    cp ynetd $out/bin/

maybe use `install -Dm`?
