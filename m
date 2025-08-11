From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 18:56:55 +0000
Message-ID: <423686.rc2267710089@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252531122@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252531122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2267710089
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/ducktors/turborepo-remote-cache";
> +    description = "This project is an open-source implementation of the Turborepo custom remote cache server.";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ humemm ];

Got it, makes sense — I’ll set mainProgram to "turborepo-remote-cache".
