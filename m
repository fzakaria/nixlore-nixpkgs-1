From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] treewide: fix whitespace according to editorconfig
Date: Wed, 14 May 2025 15:41:22 +0000
Message-ID: <407058.rc2089240795@nixpkgs.nixlore.dev>
In-Reply-To: <407058.patch.f3093674218c@nixpkgs.nixlore.dev>
References: <407058@nixpkgs.nixlore.dev> <407058.patch.f3093674218c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407058#discussion_r2089240795
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.0.json
> @@ -1202,4 +1202,4 @@
>              "size": "518841"
>          }
>      }
> -}
> \ No newline at end of file
> +}

Not sure about this one. Is this auto-generated? Might need a custom `.editorconfig` file instead.
