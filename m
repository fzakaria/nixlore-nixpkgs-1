From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Mon, 02 Dec 2024 11:53:08 +0000
Message-ID: <338610.rc1865718685@nixpkgs.nixlore.dev>
In-Reply-To: <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1865718685
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    outputHashes = {
> +      "retour-0.4.0-alpha.2" = "sha256-GtLTjErXJIYXQaOFLfMgXb8N+oyHNXGTBD0UeyvbjrA=";
> +    };
> +  };
> +  # Disable tests, they are broken on my machine
> +  doCheck = false;
> +  # lovely-injector depends on nightly features
> +  RUSTC_BOOTSTRAP = 1;

```suggestion
  env.RUSTC_BOOTSTRAP = 1;
```
