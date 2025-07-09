From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Wed, 09 Jul 2025 03:47:10 +0000
Message-ID: <423686.rc2193942390@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2193942390
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --set NODE_PATH "$out/node_modules"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/ducktors/turborepo-remote-cache";
> +    description = "This project is an open-source implementation of the Turborepo custom remote cache server.";
> +    license = lib.licenses.mit;

> [!IMPORTANT]
> Too little meta, maintainers must also be set, preferably to yourself, optionally you can add another willing person
