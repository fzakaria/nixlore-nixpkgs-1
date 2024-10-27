From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 15:40:24 +0000
Message-ID: <343246.rc1818126822@nixpkgs.nixlore.dev>
In-Reply-To: <343246.rc1818064113@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.rc1818064113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818126822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -1,39 +1,43 @@
> [...]
>      name = "cuda-native-redist-${cudaVersion}";
>      paths =
>        with cudaPackages;
>        [
> -        cuda_cudart # cuda_runtime.h cuda_runtime_api.h
> +        cuda_cudart.dev # cuda_runtime.h cuda_runtime_api.h
> +        cuda_cudart.lib
> +        cuda_cudart.static

Done.
