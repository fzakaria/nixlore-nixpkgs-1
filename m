From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktx-tools: init at 4.3.2
Date: Sun, 24 Dec 2023 21:46:11 +0000
Message-ID: <267009.rc1435882639@nixpkgs.nixlore.dev>
In-Reply-To: <267009.rc1411225504@nixpkgs.nixlore.dev>
References: <267009@nixpkgs.nixlore.dev> <267009.rc1411225504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267009#discussion_r1435882639
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktx-tools/package.nix b/pkgs/by-name/kt/ktx-tools/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +          uncompressed images.
> +        - toktx: a tool to create KTX files from PNG, Netpbm or JPEG format
> +          images. It supports mipmap generation, encoding to Basis Universal
> +          formats and Zstd supercompression.
> +    '';
> +    homepage = "https://github.com/KhronosGroup/KTX-Software";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [bonsairobo];

Bump
