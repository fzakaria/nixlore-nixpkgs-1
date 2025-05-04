From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-relay-typefaces: init at 2025-03-20, subsumes kreative-square-fonts
Date: Sun, 04 May 2025 09:07:00 +0000
Message-ID: <399148.rc2072562806@nixpkgs.nixlore.dev>
In-Reply-To: <399148.patch.91f06db7c872@nixpkgs.nixlore.dev>
References: <399148@nixpkgs.nixlore.dev> <399148.patch.91f06db7c872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399148#discussion_r2072562806
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -900,6 +900,7 @@ mapAliases {
>    kodiPlugins = kodiPackages; # Added 2021-03-09;
>    kramdown-rfc2629 = throw "'kramdown-rfc2629' has been renamed to/replaced by 'rubyPackages.kramdown-rfc2629'"; # Converted to throw 2024-10-17
>    krb5Full = krb5;
> +  kreative-square-fonts = kreative-square;

Nit: Why not just use a `throw` like the other stuff around here. Something like

```
kreative-square-fonts = throw "'kreative-square-fonts' has been renamed to 'kreative-square'";
```

?
