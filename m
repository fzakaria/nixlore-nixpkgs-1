From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stack-client: init at 5.3.1
Date: Thu, 13 Feb 2025 05:21:25 +0000
Message-ID: <381572.rc1953823710@nixpkgs.nixlore.dev>
In-Reply-To: <381572.rc1953636705@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev> <381572.rc1953636705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572#discussion_r1953823710
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stack-client/package.nix b/pkgs/by-name/st/stack-client/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "stack-client";
> +  version = "latest";
> +
> +  src = fetchurl {
> +    url = "https://filehosting-client.transip.nl/packages/stack-source-latest.tar.gz";

I have been using it as appimage for over a year, the source has not moved, this is a hosting/cloud provider in the netherlands after al. https://filehosting-client.transip.nl/stack/linux
