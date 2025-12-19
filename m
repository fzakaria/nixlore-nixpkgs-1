From: "alejandro-colomar" <alejandro-colomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Fri, 19 Dec 2025 00:08:13 +0000
Message-ID: <282329.rc2633092726@nixpkgs.nixlore.dev>
In-Reply-To: <282329.rc1506750034@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.rc1506750034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r2633092726
X-GitHub-Login: alejandro-colomar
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

Hi!

I just read the mail archives at <https://lists.reproducible-builds.org/pipermail/rb-general/2024-January/003228.html> and found about this.  I wasn't CCd in that mail (or at least I didn't receive it).

The repository was moved to <kernel.org>:

<https://git.kernel.org/pub/scm/libs/liba2i/liba2i.git/>

The releases are published here:

<https://mirrors.edge.kernel.org/pub/software/libs/liba2i/1/>

(I should do a new pre-release soon.)
