From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcp385c-cupswrapper: init at 1.1.2
Date: Sun, 22 Dec 2024 14:58:36 +0000
Message-ID: <367380.rc1894960640@nixpkgs.nixlore.dev>
In-Reply-To: <367380.rc1894955134@nixpkgs.nixlore.dev>
References: <367380@nixpkgs.nixlore.dev> <367380.rc1894955134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367380#discussion_r1894960640
X-GitHub-Login: alyssais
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

Oh, that's very interesting, and not at all what I want expecting from a EULA, although the presence of the GPL below might explain some things.

In that case, what was it about the EULA that you identified as non-free?
