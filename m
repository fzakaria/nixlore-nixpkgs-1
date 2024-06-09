From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxcs: init at 1.1.0
Date: Sun, 09 Jun 2024 12:30:16 +0000
Message-ID: <318453.rc1632257907@nixpkgs.nixlore.dev>
In-Reply-To: <318453.rc1632195821@nixpkgs.nixlore.dev>
References: <318453@nixpkgs.nixlore.dev> <318453.rc1632195821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318453#discussion_r1632257907
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxcs/package.nix b/pkgs/by-name/sx/sxcs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" "man" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 755 sxcs $out/bin/sxcs

Just learned about the `-t` option, pretty nice to avoid repeating binary name :o
