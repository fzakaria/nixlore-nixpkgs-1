From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Wed, 18 Sep 2024 00:05:20 +0000
Message-ID: <337451.rc1764229091@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1762080318@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1762080318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1764229091
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    scala-cli
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp instant-scala $out/bin/instant-scala
> +    chmod +x $out/bin/instant-scala

@Bot-wxt1221 my apologies. TIL.
