From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: init at 9.0
Date: Sat, 04 May 2024 15:16:47 +0000
Message-ID: <308687.rc1590004754@nixpkgs.nixlore.dev>
In-Reply-To: <308687.patch.fadec74becfa@nixpkgs.nixlore.dev>
References: <308687@nixpkgs.nixlore.dev> <308687.patch.fadec74becfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308687#discussion_r1590004754
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/elmerfem/default.nix b/pkgs/applications/science/engineering/elmerfem/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildInputs = [ arpack blas lapack mpi vtk];
> +meta = with lib; {
> +  homepage = "https://www.elmerfem.org";
> +  description = "Elmer is a finite element software for multiphysical problems";
> +  license = licenses.gpl2;
> +  maintainers = with maintainers; [qkqsb];
> +  platforms = platforms.unix;

add `meta.mainProgram`
