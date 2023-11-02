From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] braa: init at 0.82
Date: Thu, 02 Nov 2023 21:45:55 +0000
Message-ID: <265083.rc1380815900@nixpkgs.nixlore.dev>
In-Reply-To: <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
References: <265083@nixpkgs.nixlore.dev> <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265083#discussion_r1380815900
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 braa $out/bin/braa
> +  '';
> +
> +  meta = with lib; {
> +    description = "A mass snmp scanner.";
> +    homepage = "http://s-tech.elsat.net.pl";
> +    license = licenses.gpl2;

Deprecated identifier, please use gpl2Only or gpl2Plus as per upstream
