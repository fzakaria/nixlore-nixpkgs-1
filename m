From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Tue, 18 Nov 2025 12:12:42 +0000
Message-ID: <348202.rc2537917186@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2507986836@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2507986836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2537917186
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  curl,
> +  apple-sdk,
> +  openssl,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  name = "azure-sdk-for-cpp";
> +
> +  propagatedBuildInputs = [

> Well, by-name packages must be derivations according to the rules. I don't know whether to revert that or move it out of by-name.

I guess we need to move out of pkgs/by-name for now.

Pinging `pkgs/by-name` expert @infinisil for input.
