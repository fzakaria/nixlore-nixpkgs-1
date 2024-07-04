From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitakers-words: init at 1.97FC
Date: Thu, 04 Jul 2024 14:11:35 +0000
Message-ID: <322793.rc1665769423@nixpkgs.nixlore.dev>
In-Reply-To: <322793.rc1665577049@nixpkgs.nixlore.dev>
References: <322793@nixpkgs.nixlore.dev> <322793.rc1665577049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322793#discussion_r1665769423
X-GitHub-Login: davisrichard437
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

Will fix! If I may ask though, why is that? Is there somewhere I can read about it, or design patterns in general?
