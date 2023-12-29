From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Fri, 29 Dec 2023 09:49:59 +0000
Message-ID: <276997.rc1438122362@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1437986401@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1437986401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438122362
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share}
> +    chmod +x bin/${pname}

Replaced `${pname}` to `maltego` in `chmod`.
