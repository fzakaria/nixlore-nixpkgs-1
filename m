From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duplicacy-web init at 1.8.1
Date: Tue, 21 May 2024 19:35:44 +0000
Message-ID: <311512.rc1608862886@nixpkgs.nixlore.dev>
In-Reply-To: <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
References: <311512@nixpkgs.nixlore.dev> <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311512#discussion_r1608862886
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicacy-web/package.nix b/pkgs/by-name/du/duplicacy-web/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/bin/duplicacy-web
> +    chmod +x $out/bin/duplicacy-web
> +  '';
> +
> +  meta = with lib; {

[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
