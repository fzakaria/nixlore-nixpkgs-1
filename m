From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] braa: init at 0.82
Date: Thu, 02 Nov 2023 21:46:34 +0000
Message-ID: <265083.rc1380816347@nixpkgs.nixlore.dev>
In-Reply-To: <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
References: <265083@nixpkgs.nixlore.dev> <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265083#discussion_r1380816347
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A mass snmp scanner.";
> +    homepage = "http://s-tech.elsat.net.pl";
> +    license = licenses.gpl2;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [bycEEE];

please set `meta.mainProgram` if there is a main binary
