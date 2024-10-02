From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhsrvany: init at 1.1
Date: Wed, 02 Oct 2024 22:01:03 +0000
Message-ID: <345977.rc1785293810@nixpkgs.nixlore.dev>
In-Reply-To: <345977.patch.d6f81b77fd9a@nixpkgs.nixlore.dev>
References: <345977@nixpkgs.nixlore.dev> <345977.patch.d6f81b77fd9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345977#discussion_r1785293810
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhsrvany/package.nix b/pkgs/by-name/rh/rhsrvany/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  configureFlags = [ "--bindir=${placeholder "out"}/share/" ];
> +
> +  meta = {
> +    description = "Free equivalent of Windows \"srvany\" program for turning any Windows program or script into a service";
> +    homepage = "https://github.com/rwmjones/rhsrvany";
> +    license = lib.licenses.gpl2Only;

Would you consider adding yourself as a maintainer ?
