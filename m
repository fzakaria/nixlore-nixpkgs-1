From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Thu, 26 Jun 2025 09:00:43 +0000
Message-ID: <414036.rc2168570469@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2168566009@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2168566009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2168570469
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> +  buildInputs = [ bash ];

But still, should check if the problem found by @uninsane is really fixed
