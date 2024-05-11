From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: init at 2.90-beta.1
Date: Sat, 11 May 2024 20:30:05 +0000
Message-ID: <310194.rc1597503466@nixpkgs.nixlore.dev>
In-Reply-To: <310194.rc1597498866@nixpkgs.nixlore.dev>
References: <310194@nixpkgs.nixlore.dev> <310194.rc1597498866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310194#discussion_r1597503466
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -0,0 +1,237 @@
> [...]
> +    env = {
> +      BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
> +      BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
> +    };
> +
> +    installFlags = [ "sysconfdir=$(out)/etc" ];
> +
> +    doInstallCheck = true;

Yep, this is done now.
