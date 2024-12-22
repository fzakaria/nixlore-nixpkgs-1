From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcp385c-cupswrapper: init at 1.1.2
Date: Sun, 22 Dec 2024 14:44:55 +0000
Message-ID: <367380.rc1894956374@nixpkgs.nixlore.dev>
In-Reply-To: <367380.rc1894955134@nixpkgs.nixlore.dev>
References: <367380@nixpkgs.nixlore.dev> <367380.rc1894955134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367380#discussion_r1894956374
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcp385c-brprintconf/package.nix b/pkgs/by-name/dc/dcp385c-brprintconf/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      --replace-fail "/usr/$reldir/br%src" "/var/cache/cups/br%src"
> +  '';
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~marcin-serwin/brprintconf";
> +    description = "Decompiled source of brprintconf_dcp385c";

The EULA explicitly grants us the right to "modify, alter, translate or otherwise prepare derivative works of the Software and to reproduce and distribute [...] derivative works for any purpose." IANAL but I think decompilation should be covered by this.
