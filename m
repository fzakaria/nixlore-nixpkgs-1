From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 22:51:11 +0000
Message-ID: <271023.rc1409959644@nixpkgs.nixlore.dev>
In-Reply-To: <271023.r1756342465@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.r1756342465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409959644
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11859,6 +11859,8 @@ self: super: with self; {
>  
>    pywal = callPackage ../development/python-modules/pywal { };
>  
> +  pywalfox = callPackage ../development/python-modules/pywalfox { };

As said before, use the by-name hierarchy.
