From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Mon, 22 Apr 2024 13:53:31 +0000
Message-ID: <305300.rc1574798212@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573973531@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573973531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1574798212
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ln -s ${cxxopts}/include/cxxopts.hpp vendor/cxxopts.hpp
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ]
> +    ++ lib.optionals cudaSupport [

Ah, hm. [countersuggestion](https://github.com/NixOS/nixpkgs/pull/305300/commits/a9fefb208bf34e9b509f6b37277da4b94fbed465)?
