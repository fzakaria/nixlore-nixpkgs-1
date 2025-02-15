From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stack-client: init at 5.3.1
Date: Sat, 15 Feb 2025 22:19:10 +0000
Message-ID: <381552.rc1957200936@nixpkgs.nixlore.dev>
In-Reply-To: <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
References: <381552@nixpkgs.nixlore.dev> <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381552#discussion_r1957200936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/st/stack-client/default.nix b/pkgs/st/stack-client/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "stack-client";
> +  version = "latest";
> +
> +  src = fetchurl {
> +    url = "https://filehosting-client.transip.nl/packages/stack-source-latest.tar.gz";

Please re-use the version defined above in the URL.
