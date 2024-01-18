From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 21:35:58 +0000
Message-ID: <280062.rc1458001637@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449375813@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449375813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1458001637
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -58,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: rec {
>  
>    doCheck = true;
>  
> +  postInstall = lib.optionalString withProjData ''
> +    cp -R ${proj-data}/* $out/share/proj/

(Feel free to close any discussions where I've :+1:'ed your last reply - I don't have access to close discussions.)
