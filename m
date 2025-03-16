From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib, indi-3rdparty: 2.1.1 -> 2.1.2.1
Date: Sun, 16 Mar 2025 12:00:01 +0000
Message-ID: <378557.rc1997572590@nixpkgs.nixlore.dev>
In-Reply-To: <378557.rc1993320938@nixpkgs.nixlore.dev>
References: <378557@nixpkgs.nixlore.dev> <378557.rc1993320938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378557#discussion_r1997572590
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -173,7 +173,8 @@ let
>      postPatch = ''
>        substituteInPlace 99-asi.rules \
>          --replace-fail "/bin/echo" "${coreutils}/bin/echo" \
> -        --replace-fail "/bin/sh" "${bash}/bin/sh"
> +        --replace-fail "/bin/sh" "${bash}/bin/sh" \

I updated the replace with lib.getBin and lib.getExe where appropriate
