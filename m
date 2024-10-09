From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.8.0->1.9.0
Date: Wed, 09 Oct 2024 19:32:24 +0000
Message-ID: <341418.rc1794125209@nixpkgs.nixlore.dev>
In-Reply-To: <341418.patch.aa0078020ac8@nixpkgs.nixlore.dev>
References: <341418@nixpkgs.nixlore.dev> <341418.patch.aa0078020ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341418#discussion_r1794125209
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -114,32 +94,10 @@ stdenv.mkDerivation {
> [...]
> -      cp faiss/python/dist/*.whl "$dist/"
> -    '';
> -
> -  passthru = {
> -    inherit cudaSupport cudaPackages pythonSupport;
> -
> -    tests = {
> -      runDemos =

Would be nice to have more thorough integration testing in the long term, but I guess right now this is more of a maintenance burden
