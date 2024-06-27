From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Thu, 27 Jun 2024 05:57:55 +0000
Message-ID: <310466.rc1656504568@nixpkgs.nixlore.dev>
In-Reply-To: <310466.rc1655584359@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev> <310466.rc1655584359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#discussion_r1656504568
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1006,6 +1026,7 @@ mapAliases ({
>    openimageio2 = openimageio; # Added 2023-01-05
>    openimageio_1 = throw "'openimageio_1' has been removed, please update to 'openimageio' 2"; # Added 2023-06-14
>    openisns = open-isns; # Added 2020-01-28
> +  openjfx15 = javaPackages.openjfx15; # Added 2024-05-09

> Will admit that it is kinda weird to make it an alias right now though.

What do you mean by "right now" do you expect that in the future we will remove this attribute? When openjdk16 will be EOL as well? I'd vote for putting it in `all-packages.nix`, along with all others.
