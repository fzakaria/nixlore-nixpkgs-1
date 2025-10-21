From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Tue, 21 Oct 2025 09:08:09 +0000
Message-ID: <413785.rc2447386274@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2138499766@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2138499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2447386274
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14408,6 +14408,12 @@ with pkgs;
>    vscodium-fhs = vscodium.fhs;
>    vscodium-fhsWithPackages = vscodium.fhsWithPackages;
>  
> +  code-cursor = callPackage ../by-name/co/code-cursor/package.nix {
> +    vscode-generic = ../applications/editors/vscode/generic.nix;

ftr, `buildVscode` is introduced in #453948.
