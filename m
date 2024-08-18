From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Sun, 18 Aug 2024 21:47:12 +0000
Message-ID: <334274.rc1721068849@nixpkgs.nixlore.dev>
In-Reply-To: <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1721068849
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    homepage = "https://github.com/kata-containers/kata-containers";
> +    changelog = "https://github.com/kata-containers/kata-containers/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ thomasjm ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

```suggestion
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
