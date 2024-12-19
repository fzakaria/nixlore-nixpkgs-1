From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoenv: init at 0-unstable-2024-10-16
Date: Thu, 19 Dec 2024 09:07:52 +0000
Message-ID: <349058.rc1891400129@nixpkgs.nixlore.dev>
In-Reply-To: <349058.rc1890561074@nixpkgs.nixlore.dev>
References: <349058@nixpkgs.nixlore.dev> <349058.rc1890561074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349058#discussion_r1891400129
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoenv/package.nix b/pkgs/by-name/au/autoenv/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Per-directory shell environments sourced from .env file";
> +    homepage = "https://github.com/hyperupcall/autoenv";
> +    license = lib.licenses.mit;
> +    mainProgram = "autoenv";

Applied all suggestions and squashed the commits.
