From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nibtools: init at unstable-2024-02-22
Date: Sun, 28 Apr 2024 21:19:26 +0000
Message-ID: <291564.rc1582395906@nixpkgs.nixlore.dev>
In-Reply-To: <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
References: <291564@nixpkgs.nixlore.dev> <291564.patch.6368a5e1afc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291564#discussion_r1582395906
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nibtools/package.nix b/pkgs/by-name/ni/nibtools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv nibread nibwrite nibscan nibconv nibrepair nibsrqtest $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Git mirror of nibtools (https://c64preservation.com/dp.php?pg=nibtools";

```suggestion
    description = "tool for doing XYZ";
```
