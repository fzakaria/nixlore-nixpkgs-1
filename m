From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artalk: init at 2.8.6
Date: Sat, 04 May 2024 00:01:53 +0000
Message-ID: <308423.rc1589817342@nixpkgs.nixlore.dev>
In-Reply-To: <308423.rc1588523504@nixpkgs.nixlore.dev>
References: <308423@nixpkgs.nixlore.dev> <308423.rc1588523504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308423#discussion_r1589817342
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = artalk;
> +      command = "${artalk}/bin/Artalk --version";
> +    };
> +  };
> +
> +  meta = with lib; {

oh I forgot it
:(
Thx
