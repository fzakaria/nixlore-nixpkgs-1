From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: added darwin support; fix version
Date: Tue, 27 May 2025 04:01:03 +0000
Message-ID: <409672.rc2108112438@nixpkgs.nixlore.dev>
In-Reply-To: <409672.patch.69c0260d343e@nixpkgs.nixlore.dev>
References: <409672@nixpkgs.nixlore.dev> <409672.patch.69c0260d343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409672#discussion_r2108112438
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -105,6 +123,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ redyf ];
>      mainProgram = "yaak";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"

Has `aarch64-linux` been tested?
