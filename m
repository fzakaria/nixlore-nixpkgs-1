From: "imrying" <imrying@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 20:40:52 +0000
Message-ID: <299797.rc1543623722@nixpkgs.nixlore.dev>
In-Reply-To: <299797.rc1543515082@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.rc1543515082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1543623722
X-GitHub-Login: imrying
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

The formatter automatically puts it on a newline.
