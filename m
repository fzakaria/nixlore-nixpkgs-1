From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cgal: init at 5.6.1.post202403291426
Date: Mon, 30 Sep 2024 20:56:04 +0000
Message-ID: <344966.rc1781725118@nixpkgs.nixlore.dev>
In-Reply-To: <344966.rc1780810586@nixpkgs.nixlore.dev>
References: <344966@nixpkgs.nixlore.dev> <344966.rc1780810586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344966#discussion_r1781725118
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    )
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "CGAL bindings using SWIG";
> +    homepage = "https://github.com/CGAL/cgal-swig-bindings";
> +    license = lib.licenses.gpl3Only;

good catch!
