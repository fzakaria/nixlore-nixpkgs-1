From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Thu, 21 Nov 2024 20:22:17 +0000
Message-ID: <356831.rc1852823108@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1852823108
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/fetcher.nix b/pkgs/applications/science/math/matlab/fetcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = hash;
> +
> +  passthru.matlab = {
> +    inherit products;
> +  };
> +}

```suggestion
})
```
