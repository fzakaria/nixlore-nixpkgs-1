From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1848->1892
Date: Thu, 18 Jan 2024 16:56:47 +0000
Message-ID: <281812.rc1457735410@nixpkgs.nixlore.dev>
In-Reply-To: <281812.rc1457730338@nixpkgs.nixlore.dev>
References: <281812@nixpkgs.nixlore.dev> <281812.rc1457730338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281812#discussion_r1457735410
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -85,6 +85,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-DLLAMA_NATIVE=OFF"
>      "-DLLAMA_BUILD_SERVER=ON"
> +    "-DCMAKE_BUILD_TYPE=Release"

Thank you!
