From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:11:58 +0000
Message-ID: <268378.rc1401272735@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1401272735
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    echo "Preparing bin folder"
> +    mkdir -p $out/bin/
> +    echo "Copying comfyui files"
> +    cp -r $src/comfy $out/
> +    cp -r $src/comfy_extras $out/

If you like, here's a potential alternative to the custom `installPhase`:

- https://github.com/SomeoneSerge/pkgs/blob/f28af3c0d60500697a987794b2b1e64f70cfd3b7/python-packages/by-name/co/comfy-ui/package.nix#L55
- https://github.com/SomeoneSerge/pkgs/blob/f28af3c0d60500697a987794b2b1e64f70cfd3b7/python-packages/by-name/co/comfy-ui/pyproject.toml
