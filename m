From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Fri, 19 Dec 2025 10:06:36 +0000
Message-ID: <282329.rc2634508334@nixpkgs.nixlore.dev>
In-Reply-To: <282329.rc1506750034@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.rc1506750034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r2634508334
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "liba2i";
> +  version = "0.6";
> +
> +  src = fetchgit {
> +    url = "git://www.alejandro-colomar.es/src/alx/alx/liba2i.git";

Hello, thanks for letting me know.

I’ve closed the PR on my side as it was stalling and I no longer had the bandwidth to carry it forward.

If anyone would like to take over and continue the work, feel free to do so.
