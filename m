From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitakers-words: init at 1.97FC
Date: Thu, 04 Jul 2024 11:32:46 +0000
Message-ID: <322793.rc1665577049@nixpkgs.nixlore.dev>
In-Reply-To: <322793.patch.10ada0615992@nixpkgs.nixlore.dev>
References: <322793@nixpkgs.nixlore.dev> <322793.patch.10ada0615992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322793#discussion_r1665577049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whitakers-words/package.nix b/pkgs/by-name/wh/whitakers-words/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +      mkdir -p $out/{bin,lib/${pname}}
> +
> +      cp -r bin $out/lib/${pname}/bin
> +      cp -r lib $out/lib/${pname}/lib
> +      cp *.GEN $out/lib/${pname}/
> +      cp *.LAT $out/lib/${pname}/
> +      cp *.SEC $out/lib/${pname}/

```suggestion
      mkdir -p $out/bin $out/lib/whitakers-words

      cp -r bin $out/lib/whitakers-words/bin
      cp -r lib $out/lib/whitakers-words/lib
      cp *.GEN $out/lib/whitakers-words/
      cp *.LAT $out/lib/whitakers-words/
      cp *.SEC $out/lib/whitakers-words/
```
substituting pname like this is an anti pattern
