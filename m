From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Wed, 26 Feb 2025 12:08:35 +0000
Message-ID: <385023.rc1971473054@nixpkgs.nixlore.dev>
In-Reply-To: <385023.rc1971312851@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev> <385023.rc1971312851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023#discussion_r1971473054
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    wrapProgram $out/bin/vackup \
> +      --prefix PATH : ${lib.makeBinPath [ docker ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

We cannot set unlicense ? : 

https://github.com/BretFisher/docker-vackup/blob/main/LICENSE.txt
