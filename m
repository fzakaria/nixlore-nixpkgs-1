From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhydrogen: init at 0-unstable-2025-04-06 (bbca575b)
Date: Wed, 09 Apr 2025 08:39:23 +0000
Message-ID: <397183.rc2034801206@nixpkgs.nixlore.dev>
In-Reply-To: <397183.rc2034159202@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev> <397183.rc2034159202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183#discussion_r2034801206
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
> +  meta = with lib; {
> +    description = "A lightweight, secure, easy-to-use crypto library suitable for constrained environments.";
> +    homepage = "https://github.com/jedisct1/libhydrogen";
> +    license = licenses.isc;
> +    # maintainers = with maintainers; [ tanya1866 ];

yep, but im not in the maintainers list so i was getting eval / outpaths error so i had to comment it out
do i need to add myself to the maintainers list? or keep that empty for this package?
