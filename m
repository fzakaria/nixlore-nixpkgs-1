From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Sun, 02 Jun 2024 22:15:54 +0000
Message-ID: <305096.rc1623661589@nixpkgs.nixlore.dev>
In-Reply-To: <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.patch.40df049f425e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1623661589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    perl
> +    installShellFiles
> +  ];
> +
> +  buildInputs = [
> +    perl538Packages.XMLTokeParser

```suggestion
    perlPackages.XMLTokeParser
```
