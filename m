From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] container-structure-test: init at 1.18.1
Date: Sun, 02 Jun 2024 01:04:31 +0000
Message-ID: <316449.rc1623305865@nixpkgs.nixlore.dev>
In-Reply-To: <316449.patch.dd792b32bf89@nixpkgs.nixlore.dev>
References: <316449@nixpkgs.nixlore.dev> <316449.patch.dd792b32bf89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316449#discussion_r1623305865
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  };
> +
> +  phases = ["installPhase"];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 $src $out/bin/contaner-structure-test

typo: should be container
