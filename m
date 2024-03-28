From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 22:39:59 +0000
Message-ID: <299797.rc1543803056@nixpkgs.nixlore.dev>
In-Reply-To: <299797.rc1543515082@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.rc1543515082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1543803056
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp $src/dstep $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A tool for converting C and Objective-C headers to D modules";

This is not needed here.
Even if we suppose the line is large, it isn't too large to deserve a newline plus indentation.

Poor formatters, too much strict...
