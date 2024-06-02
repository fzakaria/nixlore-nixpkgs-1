From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Sun, 02 Jun 2024 22:16:15 +0000
Message-ID: <305096.rc1623661622@nixpkgs.nixlore.dev>
In-Reply-To: <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1623661622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # File installation and setup similar to Makefile commands below.
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    cd $src
> +    perl xmltoman xml/xmltoman.1.xml > $out/xmltoman.1
> +    perl xmltoman xml/xmlmantohtml.1.xml > $out/xmlmantohtml.1

```suggestion
    perl xmltoman xml/xmltoman.1.xml > xmltoman.1
    perl xmltoman xml/xmlmantohtml.1.xml > xmlmantohtml.1
```
