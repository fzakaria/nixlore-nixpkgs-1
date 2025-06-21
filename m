From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pullomatic: init at 0.2.1
Date: Sat, 21 Jun 2025 11:19:01 +0000
Message-ID: <418408.rc2160009424@nixpkgs.nixlore.dev>
In-Reply-To: <418408.rc2159981187@nixpkgs.nixlore.dev>
References: <418408@nixpkgs.nixlore.dev> <418408.rc2159981187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418408#discussion_r2160009424
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pullomatic/package.nix b/pkgs/by-name/pu/pullomatic/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Automated git pulls";
> +    homepage = "https://github.com/fooker/pullomatic";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

Good to know. removed.
