From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Thu, 25 Jul 2024 17:05:37 +0000
Message-ID: <329928.rc1691838007@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.3881ad221c64@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.3881ad221c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1691838007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdp/package.nix b/pkgs/by-name/rd/rdp/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install -Dm644 include/header.h -t $out/include
> +  '';
> +
> +  meta = {
> +    description = ''
> +      library providing FFI access to fast Ramer–Douglas–Peucker and
> +      Visvalingam-Whyatt line simplification algorithms
> +    '';

one line and please follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
