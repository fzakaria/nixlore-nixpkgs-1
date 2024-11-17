From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitakers-words: init at 1.97FC
Date: Sun, 17 Nov 2024 15:50:42 +0000
Message-ID: <322793.rc1845494823@nixpkgs.nixlore.dev>
In-Reply-To: <322793.rc1665577049@nixpkgs.nixlore.dev>
References: <322793@nixpkgs.nixlore.dev> <322793.rc1665577049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322793#discussion_r1845494823
X-GitHub-Login: FliegendeWurst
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

For pname specifically #277994
