From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sun, 04 Feb 2024 21:37:27 +0000
Message-ID: <285801.rc1477448700@nixpkgs.nixlore.dev>
In-Reply-To: <285801.rc1477431186@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev> <285801.rc1477431186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#discussion_r1477448700
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A security layer for Git repositories";
> +    homepage = "https://gittuf.dev";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

https://ryantm.github.io/nixpkgs/stdenv/meta/ says 

> If no platform is specified, the package does not have prebuilt binaries.

could you explain why you'd rather remove the attribute?
