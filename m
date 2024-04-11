From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Thu, 11 Apr 2024 13:57:06 +0000
Message-ID: <303276.rc1561068061@nixpkgs.nixlore.dev>
In-Reply-To: <303276.patch.55ddcaf70d70@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.patch.55ddcaf70d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1561068061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/libelf.nix b/pkgs/development/embedded/avrdude/libelf.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "ELF object file access library";
> +    homepage = "https://github.com/avrdudes/libelf";
> +    license = lib.licenses.lgpl2Plus;
> +    platforms = lib.platforms.all;

We should just copy the avrdude maintainers to have a complete meta.
