From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enum4linux-ng: refactor
Date: Wed, 27 Mar 2024 20:19:18 +0000
Message-ID: <299534.rc1541974752@nixpkgs.nixlore.dev>
In-Reply-To: <299534.patch.96f0886b8365@nixpkgs.nixlore.dev>
References: <299534@nixpkgs.nixlore.dev> <299534.patch.96f0886b8365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299534#discussion_r1541974752
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -816,7 +816,7 @@ with pkgs;
>  
>    enum4linux = callPackage ../tools/security/enum4linux { };
>  
> -  enum4linux-ng = python3Packages.callPackage ../tools/security/enum4linux-ng { };
> +  enum4linux-ng = callPackage ../tools/security/enum4linux-ng { };

Sending this to by-name hierarchy will be nice!
