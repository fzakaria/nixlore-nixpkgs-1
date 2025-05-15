From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.13.2 -> 0.24.2, move to by-name, adopt
Date: Thu, 15 May 2025 07:21:08 +0000
Message-ID: <405121.rc2090465897@nixpkgs.nixlore.dev>
In-Reply-To: <405121.rc2089571972@nixpkgs.nixlore.dev>
References: <405121@nixpkgs.nixlore.dev> <405121.rc2089571972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405121#discussion_r2090465897
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      cacert
> +      grpc-gateway
> +      protoc-gen-go
> +      protoc-gen-go-grpc
> +      protoc-gen-validate
> +    ];
> +
> +    buildPhase = ''

done
