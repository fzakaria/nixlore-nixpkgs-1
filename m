From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 14:19:09 +0000
Message-ID: <355441.rc1838185768@nixpkgs.nixlore.dev>
In-Reply-To: <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838185768
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -1,38 +1,98 @@
> [...]
> +    docbook_xml_dtd_45
> +    docbook_xsl
> +    findXMLCatalogs
>    ];
>  
>    mesonFlags = [
>      "-Ddocs=true"
>      "-Dmans=true"

```suggestion
    (lib.mesonBool "docs" true)
    (lib.mesonBool "mans" true)
```
