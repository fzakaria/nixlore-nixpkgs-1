From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpp-fcl -> coal: 2.4.5 -> 3.0.0
Date: Fri, 13 Dec 2024 15:52:51 +0000
Message-ID: <357705.rc1884137527@nixpkgs.nixlore.dev>
In-Reply-To: <357705.rc1884118750@nixpkgs.nixlore.dev>
References: <357705@nixpkgs.nixlore.dev> <357705.rc1884118750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357705#discussion_r1884137527
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
> @@ -74,8 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "Extension of the Flexible Collision Library";
> -    homepage = "https://github.com/humanoid-path-planner/hpp-fcl";
> +    description = "Collision Detection Library, previously hpp-fcl";
> +    homepage = "https://github.com/coal-library/coal";
>      license = lib.licenses.bsd3;

I guess you mean `finalAttrs.src.tag` ?
