From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix-workspace: 24.5.0.76 -> 24.8.0.98
Date: Mon, 02 Dec 2024 16:50:49 +0000
Message-ID: <360106.rc1866220111@nixpkgs.nixlore.dev>
In-Reply-To: <360106.rc1866165302@nixpkgs.nixlore.dev>
References: <360106@nixpkgs.nixlore.dev> <360106.rc1866165302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360106#discussion_r1866220111
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -29,7 +29,7 @@ let
>      paths = [ opencv4 ];
>      postBuild = ''
>        for so in ${opencv4}/lib/*.so; do
> -        ln -s "$so" $out/lib/$(basename "$so").407
> +        ln -s "$so" $out/lib/$(basename "$so").410

Just looked at those Xen changes, my condolences. Can we maybe change every supported version for this package to have a different crying emoji appended to all of the binaries and desktop file?
