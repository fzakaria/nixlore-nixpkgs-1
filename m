From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcp385c-cupswrapper: init at 1.1.2
Date: Sun, 22 Dec 2024 15:16:50 +0000
Message-ID: <367380.rc1894966425@nixpkgs.nixlore.dev>
In-Reply-To: <367380.rc1894955134@nixpkgs.nixlore.dev>
References: <367380@nixpkgs.nixlore.dev> <367380.rc1894955134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367380#discussion_r1894966425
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

> The drivers distributed under the EULA typically do not have their source code available and it states that the license should not "be construed as Brother's implied agreement or undertakings to disclose and/or distribute the source code of the Software."

That's true, but is sort of orthogonal to license.  I can license a binary under the MIT license without providing source code, and while that makes my software non-free, it doesn't make the MIT license a non-free license.

> Moreover there is no mention whether the user may sell the software, which is usually present in similar licenses, though perhaps "distribute" covers this.

Hmm yeah, I'm not sure.  Would be good to get another opinion.
