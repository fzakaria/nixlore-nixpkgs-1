From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synochat: init at 1.2.3-0232
Date: Tue, 15 Jul 2025 17:18:36 +0000
Message-ID: <378881.rc2208099856@nixpkgs.nixlore.dev>
In-Reply-To: <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
References: <378881@nixpkgs.nixlore.dev> <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378881#discussion_r2208099856
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synochat/package.nix b/pkgs/by-name/sy/synochat/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +
> +  runtimeInputs = [
> +    lsb-release
> +    xdg-utils
> +    xdg-user-dirs
> +  ];

Using a variable allows those to be overridden, hence the usage of `finalAttrs`
