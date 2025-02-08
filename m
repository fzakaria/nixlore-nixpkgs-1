From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildfly: init 24.0.1
Date: Sat, 08 Feb 2025 20:12:35 +0000
Message-ID: <380385.rc1947940272@nixpkgs.nixlore.dev>
In-Reply-To: <380385.rc1947939818@nixpkgs.nixlore.dev>
References: <380385@nixpkgs.nixlore.dev> <380385.rc1947939818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380385#discussion_r1947940272
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildfly/package.nix b/pkgs/by-name/wi/wildfly/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  writeScript,
> +  nixosTests,
> +  jq,
> +  cacert,
> +  curl,
> +}:
> +
> +stdenv.mkDerivation rec {

ok, can you help me with an example so I can implement it quickly?
