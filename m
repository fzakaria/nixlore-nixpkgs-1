From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: use strictDeps
Date: Wed, 06 Nov 2024 11:30:02 +0000
Message-ID: <353329.rc1830862494@nixpkgs.nixlore.dev>
In-Reply-To: <353329.patch.06715a236845@nixpkgs.nixlore.dev>
References: <353329@nixpkgs.nixlore.dev> <353329.patch.06715a236845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353329#discussion_r1830862494
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -48,22 +48,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  buildInputs = [
> -    docbook_xml_dtd_45
> -    docbook_xsl
>      libxml2
>      libxslt
>    ];
>  
> +  buildInputs = [ ];

```suggestion
```
