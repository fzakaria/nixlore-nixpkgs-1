From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Tue, 09 Jul 2024 13:34:55 +0000
Message-ID: <325779.rc1670543918@nixpkgs.nixlore.dev>
In-Reply-To: <325779.rc1670521010@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.rc1670521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1670543918
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D wcurl $out/bin/wcurl

I'm no sure, you might be right! I guess `555` wins if this does not cause any issues. I saw `755` quite often and didn't really challenged it, so maybe someone else other could give you a better answer
