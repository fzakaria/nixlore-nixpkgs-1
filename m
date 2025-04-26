From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxker: 0.10.2 -> 0.10.3
Date: Sat, 26 Apr 2025 02:13:51 +0000
Message-ID: <401820.rc2061115814@nixpkgs.nixlore.dev>
In-Reply-To: <401820.patch.73d9450a13fc@nixpkgs.nixlore.dev>
References: <401820@nixpkgs.nixlore.dev> <401820.patch.73d9450a13fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401820#discussion_r2061115814
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
> @@ -2,19 +2,22 @@
> [...]
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-77oMoKzhe+vrdAwn85A6tj35EOz/ylZh5imdmRjkR3k=";
> +  cargoHash = "sha256-d6jaOtB6S8R6cdqLUnuPhDP6q9Hl6FTieFEiBibiDDE=";
> +
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {

Could you remove the `with lib;`?
