From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: fix endless reruns when generating bbl
Date: Tue, 08 Oct 2024 04:46:10 +0000
Message-ID: <347087.rc1791178316@nixpkgs.nixlore.dev>
In-Reply-To: <347087.rc1791115990@nixpkgs.nixlore.dev>
References: <347087@nixpkgs.nixlore.dev> <347087.rc1791115990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347087#discussion_r1791178316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -30,9 +30,17 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-xZHYiaQ8ASUwu0ieHIXcjRaH06SQoB6OR1y7Ok+FjAs=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "1155-fix-endless-reruns-when-generating-bbl";

Sure go for it.
