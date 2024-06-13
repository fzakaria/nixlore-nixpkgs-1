From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 16:55:20 +0000
Message-ID: <317258.rc1638552594@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1638552594
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      third_party/skcms/**/*.h
> +  '';
> +
> +  meta = {
> +    description = "Complete 2D graphic library for drawing Text, Geometries, and Images (Aseprite's fork)";
> +    homepage = "https://skia.org/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ ];

I suggest you link to `aseprite.meta.maintainers` here. Because it is a dependency of it.

Referencing aseprite Nix package (`aseprite.meta.maintainers`) will work.
