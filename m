From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: 0.9.53 -> 0.9.81
Date: Fri, 24 Jan 2025 00:22:31 +0000
Message-ID: <374600.rc1927917228@nixpkgs.nixlore.dev>
In-Reply-To: <374600.rc1927873753@nixpkgs.nixlore.dev>
References: <374600@nixpkgs.nixlore.dev> <374600.rc1927873753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374600#discussion_r1927917228
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
> @@ -40,6 +41,13 @@ buildGoModule rec {
>        $out/share/museum
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "photos-(.*)"

done. thanks!
