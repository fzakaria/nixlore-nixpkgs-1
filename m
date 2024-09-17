From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Tue, 17 Sep 2024 21:01:50 +0000
Message-ID: <342633.rc1764012488@nixpkgs.nixlore.dev>
In-Reply-To: <342633.patch.a468405d67ff@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.patch.a468405d67ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1764012488
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -517,4 +517,37 @@ rec {
> [...]
> +        str
> +        path
> +        (attrsOf valueType)
> +        (listOf valueType)
> +      ] // {
> +        description = "XML value";
> +      };
> +    in valueType;

to be honest: i just copied and pasted this from the json... not sure if this is a problem
