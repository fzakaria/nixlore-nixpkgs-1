From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: add a lower-case shortcut
Date: Thu, 27 Feb 2025 11:04:56 +0000
Message-ID: <385525.rc1973366340@nixpkgs.nixlore.dev>
In-Reply-To: <385525.patch.693442b29d33@nixpkgs.nixlore.dev>
References: <385525@nixpkgs.nixlore.dev> <385525.patch.693442b29d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385525#discussion_r1973366340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
> @@ -32,6 +32,7 @@ buildGoModule rec {
>  
>    postInstall = ''
>      rm -f $out/bin/AndroidNDKBuild
> +    ln -s $out/bin/BaiduPCS-Go $out/bin/baidupcs-go

What is the binary name according to upstream docs? We should keep that. Is it is only lower case we can rename the binary.
