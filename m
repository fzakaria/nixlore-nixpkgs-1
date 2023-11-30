From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litterbox: init at 1.9
Date: Thu, 30 Nov 2023 20:29:45 +0000
Message-ID: <266526.rc1411226712@nixpkgs.nixlore.dev>
In-Reply-To: <266526.patch.5c2dd96da8dc@nixpkgs.nixlore.dev>
References: <266526@nixpkgs.nixlore.dev> <266526.patch.5c2dd96da8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266526#discussion_r1411226712
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litterbox/package.nix b/pkgs/by-name/li/litterbox/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ libressl sqlite ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildFlags = [ "all" ];
> +
> +  meta = with lib; {
> +    homepage = "https://code.causal.agency/june/litterbox";

asciibetical order, please
