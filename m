From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.8.0->1.9.0
Date: Sun, 15 Sep 2024 22:33:41 +0000
Message-ID: <341418.rc1760367316@nixpkgs.nixlore.dev>
In-Reply-To: <341418.patch.aa0078020ac8@nixpkgs.nixlore.dev>
References: <341418@nixpkgs.nixlore.dev> <341418.patch.aa0078020ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341418#discussion_r1760367316
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -54,18 +54,18 @@ stdenv.mkDerivation {
> [...]
> -  postPatch = ''
> -    substituteInPlace faiss/python/swigfaiss.swig \
> -      --replace-fail '#ifdef SWIGWORDSIZE64' '#if (__SIZEOF_LONG__ == 8)'
> -  '';
> +  # postPatch = ''
> +  #   substituteInPlace faiss/python/swigfaiss.swig \
> +  #     --replace-fail '#ifdef SWIGWORDSIZE64' '#if (__SIZEOF_LONG__ == 8)'
> +  # '';

Might as well delete
