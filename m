From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserialport: enable on windows
Date: Fri, 28 Mar 2025 10:38:37 +0000
Message-ID: <392144.rc2018364128@nixpkgs.nixlore.dev>
In-Reply-To: <392144.patch.db35edb2001b@nixpkgs.nixlore.dev>
References: <392144@nixpkgs.nixlore.dev> <392144.patch.db35edb2001b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392144#discussion_r2018364128
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserialport/package.nix b/pkgs/by-name/li/libserialport/package.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
>    version = "0.1.2";
>  
>    src = fetchurl {
> -    url = "https://sigrok.org/download/source/libserialport/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-XeuStcpywDR7B7eGhINQ3sotz9l1zmE7jg4dlHpLTKk=";
> +    url = "https://sigrok.org/download/source/libserialport/libserialport-${version}.tar.gz";
> +    hash = "sha256-XeuStcpywDR7B7eGhINQ3sotz9l1zmE7jg4dlHpLTKk=";

Please keep commits on topic. (This has nothing to do with enabling Windows support.) Adding multiple commits in a PR is fine.
