From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: update homepage
Date: Fri, 13 Sep 2024 17:41:42 +0000
Message-ID: <314443.rc1759249440@nixpkgs.nixlore.dev>
In-Reply-To: <314443.patch.dea1d488da5d@nixpkgs.nixlore.dev>
References: <314443@nixpkgs.nixlore.dev> <314443.patch.dea1d488da5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314443#discussion_r1759249440
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comodoro/default.nix b/pkgs/applications/misc/comodoro/default.nix
> @@ -39,7 +39,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = with lib; {
>      description = "CLI to manage your time.";
> -    homepage = "https://pimalaya.org/comodoro/";
> +    homepage = "https://pimalaya.org/comodoro/cli/latest/";

Neither url work, changed to https://github.com/pimalaya/comodoro and updated commit msg.
