From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: init at 1.13.0
Date: Thu, 19 Oct 2023 22:04:01 +0000
Message-ID: <262139.rc1366185083@nixpkgs.nixlore.dev>
In-Reply-To: <262139.patch.6af690aaf118@nixpkgs.nixlore.dev>
References: <262139@nixpkgs.nixlore.dev> <262139.patch.6af690aaf118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262139#discussion_r1366185083
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  strictDeps = true;
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DWITH_OTLP_HTTP=ON"
> +    "-DWITH_OTLP_GRPC=ON"
> +    "-DWITH_ABSEIL=ON"
> +    "-DWITH_USE_NLOHMANN_JSON=ON"

This is inferred.
```suggestion
```
