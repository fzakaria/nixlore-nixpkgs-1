From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitakers-words: init at 1.97FC
Date: Thu, 04 Jul 2024 11:33:16 +0000
Message-ID: <322793.rc1665577526@nixpkgs.nixlore.dev>
In-Reply-To: <322793.patch.10ada0615992@nixpkgs.nixlore.dev>
References: <322793@nixpkgs.nixlore.dev> <322793.patch.10ada0615992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322793#discussion_r1665577526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whitakers-words/package.nix b/pkgs/by-name/wh/whitakers-words/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      maintainers = [ lib.maintainers.davisrichard437 ];
> +      mainProgram = "words";
> +    };
> +  };
> +
> +  script = writeShellScriptBin "words"
> +    ''
> +      cd ${pkg}/lib/${pkg.pname}

```suggestion
      cd ${pkg}/lib/whitakers-words
```
