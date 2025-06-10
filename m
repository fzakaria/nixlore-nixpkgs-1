From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ly: 1.0.3 -> 1.1.0
Date: Tue, 10 Jun 2025 21:39:30 +0000
Message-ID: <414490.rc2138809156@nixpkgs.nixlore.dev>
In-Reply-To: <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
References: <414490@nixpkgs.nixlore.dev> <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414490#discussion_r2138809156
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
> @@ -1,51 +1,55 @@
> [...]
>    '';
> +  zigBuildFlags = [
> +    "-Denable_x11_support=${lib.boolToString x11Support}"
> +  ];
>  
>    passthru.tests = { inherit (nixosTests) ly; };
>  
>    meta = with lib; {

Remove with lib ?
