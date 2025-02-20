From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapysdr: fix searchPath
Date: Thu, 20 Feb 2025 04:22:10 +0000
Message-ID: <383264.rc1962837267@nixpkgs.nixlore.dev>
In-Reply-To: <383264.patch.959e03c7fdc2@nixpkgs.nixlore.dev>
References: <383264@nixpkgs.nixlore.dev> <383264.patch.959e03c7fdc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383264#discussion_r1962837267
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
> @@ -17,6 +17,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "soapysdr";
> +  # Don't forget to change passthru.abiVersion
>    version = "0.8.2-pre";
>  
>    src = fetchFromGitHub {

https://github.com/pothosware/SoapySDR/commit/309335ec6a52eb712387ed025d705a3c0f7a1e24

Maybe we should update the commit while we're at it.
