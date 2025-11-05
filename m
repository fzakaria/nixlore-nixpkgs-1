From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Wed, 05 Nov 2025 12:38:26 +0000
Message-ID: <348202.rc2494296624@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2494296624
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,232 @@
> [...]
> +    cmakeFlags = [
> +      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +      "-Duse_installed_dependencies=ON"
> +    ];
> +
> +    meta = {
> +      homepage = "https://github.com/Azure/umock-c";
> +      description = " A pure C mocking library";

```suggestion
      description = " Pure C mocking library";
```
