From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Fri, 19 Apr 2024 09:44:51 +0000
Message-ID: <305096.rc1572116607@nixpkgs.nixlore.dev>
In-Reply-To: <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1572116607
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cd $src
> +    ${perl}/bin/perl xmltoman xml/xmltoman.1.xml > $out/usr/local/man/man1/xmltoman.1.gz
> +    ${perl}/bin/perl xmlmantohtml xml/xmlmantohtml.1.xml > $out/usr/local/man/man1/xmlmantohtml.1.gz
> +    make DESTDIR=$out
> +  '';
> +
> +  meta = with lib; {
> +    description = "xmltoman and xmlmantohtml are two very simple scripts for converting xml to groff or html.";

```suggestion
    description = "Two very simple scripts for converting xml to groff or html";
```
