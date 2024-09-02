From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Mon, 02 Sep 2024 15:05:13 +0000
Message-ID: <336494.rc1741046943@nixpkgs.nixlore.dev>
In-Reply-To: <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1741046943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -39,47 +35,18 @@ rustPlatform.buildRustPackage {
> [...]
> +  pnpmRoot = "theseus_gui";
>  
>    nativeBuildInputs = [
>      cargo-tauri
>      desktop-file-utils
> -    pnpm_8
>      nodejs
> +    pnpm_8.configHook

Note so great that this gets moved 2 commits after this again
