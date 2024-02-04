From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sun, 04 Feb 2024 21:44:47 +0000
Message-ID: <285801.rc1477455602@nixpkgs.nixlore.dev>
In-Reply-To: <285801.rc1477431186@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev> <285801.rc1477431186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#discussion_r1477455602
X-GitHub-Login: sikmir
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

It's set by default for Go modules, see https://github.com/NixOS/nixpkgs/blob/4cf45689d470c5dbf83f9b00f25dd670237efe0d/pkgs/build-support/go/module.nix#L302
