From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {faust2,faustlive,faust2*}: move to pkgs/by-name
Date: Thu, 15 May 2025 15:25:12 +0000
Message-ID: <407376.rc2091452627@nixpkgs.nixlore.dev>
In-Reply-To: <407376.rc2091433819@nixpkgs.nixlore.dev>
References: <407376@nixpkgs.nixlore.dev> <407376.rc2091433819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407376#discussion_r2091452627
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
> @@ -267,7 +265,7 @@ let
>  
>      let
>  
> -      runtimePath = concatStringsSep ":" (map (p: "${p}/bin") ([ faust ] ++ runtimeInputs));
> +      runtimePath = lib.concatStringsSep ":" (map (p: "${p}/bin") ([ faust ] ++ runtimeInputs));

Probably, but let's not do it in this PR.
