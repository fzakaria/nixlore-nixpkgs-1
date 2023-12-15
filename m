From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rescrobbled: init at 0.7.1
Date: Fri, 15 Dec 2023 23:20:14 +0000
Message-ID: <274553.rc1428579035@nixpkgs.nixlore.dev>
In-Reply-To: <274553.r1785049002@nixpkgs.nixlore.dev>
References: <274553@nixpkgs.nixlore.dev> <274553.r1785049002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274553#discussion_r1428579035
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rescrobbled/default.nix b/pkgs/applications/audio/rescrobbled/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  checkFlags = [    
> +    "--skip=filter::tests::test_filter_script"    
> +  ];    
> +    
> +  meta = with lib; {    
> +    description = "MPRIS music scrobbler daemon";    
> +    homepage = "https://github.com/InputUsername/rescrobbled";    
> +    license = licenses.gpl3;

use gpl3Only or gpl3Plus
