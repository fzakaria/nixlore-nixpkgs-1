From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 21:04:19 +0000
Message-ID: <301416.rc1571378872@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.843b91a0eee0@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.843b91a0eee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1571378872
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -86,7 +86,7 @@ let
>      [
>        (import ../development/cuda-modules/setup-hooks/extension.nix)
>        (callPackage ../development/cuda-modules/cuda/extension.nix { inherit cudaVersion; })

We could still add your comment about which `callPackage` this is - this would be the place.
