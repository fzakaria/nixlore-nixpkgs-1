From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Fri, 02 Aug 2024 23:55:19 +0000
Message-ID: <331862.rc1702405799@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1702391458@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1702391458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702405799
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "GitKraken CLI is the ultimate CLI for Git collaboration";
> +    homepage = "https://www.gitkraken.com";
> +    license = lib.licenses.unfree;
> +    maintainers = [ lib.maintainers.pinage404 ];
> +    mainProgram = "gk";
> +    platforms = [ "x86_64-linux" ];

Is it ok to merge this one first, then do another PR to add the others platforms ?
