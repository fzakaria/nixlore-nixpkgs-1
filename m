From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:05:01 +0000
Message-ID: <402019.rc2197681857@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.61bb2e6c709f@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.61bb2e6c709f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197681857
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/samples.nix b/pkgs/by-name/de/depthai-core/samples.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    cp spimpl.h $out/include/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Header-only C++ library for various samples";

```suggestion
    description = "Header-only C++ library for various depthai samples";
```
