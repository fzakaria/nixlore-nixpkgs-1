From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sat, 02 Aug 2025 09:13:36 +0000
Message-ID: <421159.rc2249179060@nixpkgs.nixlore.dev>
In-Reply-To: <421159.rc2249170264@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.rc2249170264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2249179060
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  buildInputs = [
> +    fmt
> +    catch2
> +    cxxopts
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 $out/bin/proton-mail-export${stdenv.hostPlatform.extensions.library} -t $out/lib

~~Yeah, should it go in $out/lib instead?~~ Ah, I know what you mean now.
