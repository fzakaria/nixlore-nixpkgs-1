From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resynthesizer: Switch to Scheme UI plugin
Date: Sat, 19 Apr 2025 11:17:17 +0000
Message-ID: <399870.rc2051456125@nixpkgs.nixlore.dev>
In-Reply-To: <399870.patch.bc172f0f72c4@nixpkgs.nixlore.dev>
References: <399870@nixpkgs.nixlore.dev> <399870.patch.bc172f0f72c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399870#discussion_r2051456125
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -224,19 +224,15 @@ lib.makeScope pkgs.newScope (
>          Filters/Render/Texture...
>        */
>        pname = "resynthesizer";
> -      version = "2.0.3";
> +      version = "0-unstable-2024-02-03";
>        buildInputs = with pkgs; [ fftw ];
>        nativeBuildInputs = with pkgs; [ autoreconfHook ];
>        makeFlags = [ "GIMP_LIBDIR=${placeholder "out"}/${gimp.targetLibDir}" ];

Is this still needed? Skimming the diff, it might not be https://github.com/bootchk/resynthesizer/compare/master...itr-tert:gimp-resynthesizer-scm:master
