From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 08 Apr 2024 08:21:52 +0000
Message-ID: <302269.rc1555414134@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1555261245@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1555261245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1555414134
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-hvWuxFkzhOSCplPtyjRtn36bIk6KdPBcpr3lAmiAyfE=";
> +  };
> +
> +  build-systems = [ pkg-config ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin

so exactly how am i going to output the binaries if i remove mkdir -p $out/bin?
