From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Wed, 17 Apr 2024 17:16:34 +0000
Message-ID: <303758.rc1569191591@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1569191591
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Greenbone Vulnerability Manager - The database backend for the Greenbone Community Edition";
> +    homepage = "https://github.com/greenbone/gvmd";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ tochiaha ];
> +    mainProgram = "gvmd";

If `platforms` is unset, the package will not show any supported platforms on search.nixos.org.
