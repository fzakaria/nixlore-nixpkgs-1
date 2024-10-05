From: "bornedj" <bornedj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 05 Oct 2024 15:50:15 +0000
Message-ID: <343326.rc1788636842@nixpkgs.nixlore.dev>
In-Reply-To: <343326.rc1788384664@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.rc1788384664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1788636842
X-GitHub-Login: bornedj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    tsc -b && yarn bazel build :npm
> +
> +    runHook postBuild
> +  '';
> +
> +  meta = {
> +    description = "lsp for angular completions, AOT diagnostic, quick info and go to definitions";

Was this just for capitalization? Otherwise it's basically taken from the README.
