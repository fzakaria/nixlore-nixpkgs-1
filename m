From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Tue, 23 Jul 2024 18:42:17 +0000
Message-ID: <303758.rc1688534117@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1688524814@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1688524814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1688534117
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    runHook postConfigure
> +  '';
> +
> +  postConfigure = ''
> +    mkdir -p \
> +      $out/var/lib/gvm/{scap-data,cert-data,data-objects} \
> +      $out/run/gvmd/gvmd.pid

missed that, is out now everything works as normal.
