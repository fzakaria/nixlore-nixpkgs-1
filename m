From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stack-client: init at 5.3.1
Date: Sat, 15 Feb 2025 22:21:56 +0000
Message-ID: <381552.rc1957201226@nixpkgs.nixlore.dev>
In-Reply-To: <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
References: <381552@nixpkgs.nixlore.dev> <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381552#discussion_r1957201226
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/st/stack-client/kdsingleapplication.nix b/pkgs/st/stack-client/kdsingleapplication.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cmakeFlags = [
> +    "-DKDSingleApplication_QT6=ON"
> +    "-DKDSingleApplication_EXAMPLES=OFF"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Single instance application library for Qt6";
> +    homepage = "https://github.com/KDAB/KDSingleApplication";

```suggestion
    homepage = "https://github.com/KDAB/KDSingleApplication";
    changelog = "https://github.com/KDAB/KDSingleApplication/releases/v${version}";
```

Having a changelog, ideally pointing right at the correct version, is always nice for update PRs.
