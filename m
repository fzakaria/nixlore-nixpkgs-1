From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Mon, 24 Jun 2024 20:06:52 +0000
Message-ID: <321668.rc1651555193@nixpkgs.nixlore.dev>
In-Reply-To: <321668.rc1651535152@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev> <321668.rc1651535152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#discussion_r1651555193
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      #!/bin/sh
> +      $out/games/$app $out/share/games/smw
> +    EOF
> +      chmod +x $out/bin/$app
> +    done
> +  '';
> +
> +  meta = with lib; {

`with lib` removed and file formatted with the `nixfmt-rfc-style` nix package :+1:.
