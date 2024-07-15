From: "YvanDaSilva" <YvanDaSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcl: 0.8.9 -> 0.9.0
Date: Mon, 15 Jul 2024 15:20:02 +0000
Message-ID: <324842.rc1678004887@nixpkgs.nixlore.dev>
In-Reply-To: <324842.rc1669877859@nixpkgs.nixlore.dev>
References: <324842@nixpkgs.nixlore.dev> <324842.rc1669877859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324842#discussion_r1678004887
X-GitHub-Login: YvanDaSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kclvm/package.nix b/pkgs/by-name/kc/kclvm/package.nix
> @@ -7,27 +7,26 @@
> [...]
> +      "protoc-bin-vendored-3.1.0" = "sha256-RRqpPMJygpKGG5NYzD93iy4htpVqFhYMmfPgbRtpUqg=";
>      };
>    };
>  
>    nativeBuildInputs = [ pkg-config protobuf ];
>  
> -  patches = [ ./enable_protoc_env.patch ];
> -

Made the PR HERE: https://github.com/NixOS/nixpkgs/pull/327390

It works on both nixos x86 and darwin aarch
