From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glycin-loaders: 1.0.1 -> 1.1.1
Date: Fri, 18 Oct 2024 08:43:17 +0000
Message-ID: <349368.rc1806120604@nixpkgs.nixlore.dev>
In-Reply-To: <349368.patch.096186d8744c@nixpkgs.nixlore.dev>
References: <349368@nixpkgs.nixlore.dev> <349368.patch.096186d8744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349368#discussion_r1806120604
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -49,12 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "-Dglycin-loaders=true"
> +    "-Dlibglycin=false"
> +    "-Dvapi=false"
> +  ];
> +
>    passthru = {
>      updateScript = gnome.updateScript {
>        packageName = "glycin-loaders";

```suggestion
      attrPath = "glycin-loaders";
      packageName = "glycin";
```
