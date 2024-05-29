From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: install man page
Date: Wed, 29 May 2024 08:51:11 +0000
Message-ID: <315369.rc1618485247@nixpkgs.nixlore.dev>
In-Reply-To: <315369.rc1617774885@nixpkgs.nixlore.dev>
References: <315369@nixpkgs.nixlore.dev> <315369.rc1617774885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315369#discussion_r1618485247
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -16,6 +16,12 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "sha256-g5h0A1BJqzOZaSVUxyi7IsCcrbto4+7+HpiVjFZy50Y=";
>    };
>  
> +  outputs = [ "out" "man" ];
> +  postInstall = ''
> +    mkdir -p $man/share/man/man1

done
