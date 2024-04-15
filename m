From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rs: fix darwin
Date: Mon, 15 Apr 2024 12:25:31 +0000
Message-ID: <304129.rc1565707599@nixpkgs.nixlore.dev>
In-Reply-To: <304129.patch.057c8ca96d28@nixpkgs.nixlore.dev>
References: <304129@nixpkgs.nixlore.dev> <304129.patch.057c8ca96d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304129#discussion_r1565707599
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rs/package.nix b/pkgs/by-name/rs/rs/package.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  patches = [
> +    ./macos.patch

Give it a more descriptive name and a comment
