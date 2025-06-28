From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euphonica: init at 0.94.1-alpha
Date: Sat, 28 Jun 2025 08:17:20 +0000
Message-ID: <420363.rc2173169961@nixpkgs.nixlore.dev>
In-Reply-To: <420363.patch.2aaf840753f4@nixpkgs.nixlore.dev>
References: <420363@nixpkgs.nixlore.dev> <420363.patch.2aaf840753f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420363#discussion_r2173169961
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    sqlite
> +    libxml2
> +  ];
> +
> +  meta = {
> +    description = "MPD client with delusions of grandeur, made with Rust, GTK and Libadwaita";
> +    homepage = "https://github.com/htkhiem/euphonica";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/htkhiem/euphonica/blob/main/data/io.github.htkhiem.Euphonica.metainfo.xml.in#L14

Or you can also add cc0, but it's not important
