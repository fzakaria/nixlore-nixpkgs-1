From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Sat, 20 Jul 2024 21:59:47 +0000
Message-ID: <303758.rc1685542230@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1685541775@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1685541775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1685542230
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p \
> +      $out/var/lib/gvm/gvmd/gvm-checking \
> +      $out/run/gvmd/gvmd.pid
> +  '';
> +
> +  meta = with lib; {

changelog is missing:

> meta.changelog = "https://github.com/greenbone/gvmd/releases/tag/v${version}";
