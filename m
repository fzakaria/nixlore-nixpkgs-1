From: "YvanDaSilva" <YvanDaSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcl: 0.8.9 -> 0.9.0
Date: Wed, 10 Jul 2024 16:12:59 +0000
Message-ID: <324842.rc1672601540@nixpkgs.nixlore.dev>
In-Reply-To: <324842.rc1669877859@nixpkgs.nixlore.dev>
References: <324842@nixpkgs.nixlore.dev> <324842.rc1669877859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324842#discussion_r1672601540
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

@selfuryon @Peefy 
Feel free to have a look, I updated https://github.com/NixOS/nixpkgs/compare/master...YvanDaSilva:nixpkgs:kcl-update

EDIT:

It produces the binary as expected, the wrap as well. (140MB binary)


For now I just disabled postfix in order to see if I can at least get it to start executing. Then I'll enable it back again.
