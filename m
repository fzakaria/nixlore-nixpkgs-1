From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at 0.12
Date: Thu, 04 Jul 2024 04:22:04 +0000
Message-ID: <324068.rc1665094413@nixpkgs.nixlore.dev>
In-Reply-To: <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
References: <324068@nixpkgs.nixlore.dev> <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324068#discussion_r1665094413
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/FPGAwars/icestudio/releases/download/v${version}/${pname}-${version}-linux64.AppImage";
> +    hash = "sha256-s+hvD+S2f30u8GrYadFOIjexmyicw6bOlFOvyYyjHeE=";
> +  };
> +  extraPkgs = pkgs: [ pkgs.python3 ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

Better to avoid it
