From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] firewalld: repackage
Date: Sat, 12 Apr 2025 08:12:44 +0000
Message-ID: <389437.rc2040605189@nixpkgs.nixlore.dev>
In-Reply-To: <389437.patch.afd5a4bf7ba9@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev> <389437.patch.afd5a4bf7ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437#discussion_r2040605189
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
> @@ -77,40 +88,79 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Firewall daemon with D-Bus interface";
> -    homepage = "https://github.com/firewalld/firewalld";
> +    homepage = "https://firewalld.org";
> +    downloadPage = "https://github.com/firewalld/firewalld/releases";
>      license = licenses.gpl2Plus;
> -    maintainers = [ ];
> +    sourceProvenance = [ sourceTypes.fromSource ];

```suggestion
```

This is set by default
