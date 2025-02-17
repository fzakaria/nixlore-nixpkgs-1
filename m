From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-review: init at 0.4.0
Date: Mon, 17 Feb 2025 02:18:09 +0000
Message-ID: <382713.rc1957500920@nixpkgs.nixlore.dev>
In-Reply-To: <382713.patch.ebd23f3d766f@nixpkgs.nixlore.dev>
References: <382713@nixpkgs.nixlore.dev> <382713.patch.ebd23f3d766f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382713#discussion_r1957500920
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-review/package.nix b/pkgs/by-name/ku/kube-review/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-0wDapaV1e6QNZWeHG86t12iu1yW1LW6mnpdWIrwvBFk=";
> +  };
> +
> +  vendorHash = "sha256-lzhjIX+67S+68erlJNHVXMKgRFUUyG+ymZEKVKRRpRc=";
> +  ldflags = [
> +    "-X github.com/anderseknert/kube-review/cmd.version=v${version}"
> +  ];
> +

add passthru.updateScript = nix-update-script { };
