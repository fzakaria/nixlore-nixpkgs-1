From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aerc: 0.17.0 -> 0.18.0
Date: Wed, 03 Jul 2024 01:34:34 +0000
Message-ID: <324167.rc1663365505@nixpkgs.nixlore.dev>
In-Reply-To: <324167.patch.bf2b979c7114@nixpkgs.nixlore.dev>
References: <324167@nixpkgs.nixlore.dev> <324167.patch.bf2b979c7114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324167#discussion_r1663365505
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
> @@ -45,7 +46,7 @@ buildGoModule rec {
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
>    pythonPath = [
> -    python3.pkgs.vobject
> +    python3Packages.vobject
>    ];
>  
>    buildInputs = [ python3 notmuch gawk ];

Here too
