From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts add fa-IR (Persian)
Date: Tue, 07 Nov 2023 23:51:18 +0000
Message-ID: <264409.rc1385750419@nixpkgs.nixlore.dev>
In-Reply-To: <264409.patch.bd9e9e37bf36@nixpkgs.nixlore.dev>
References: <264409@nixpkgs.nixlore.dev> <264409.patch.bd9e9e37bf36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264409#discussion_r1385750419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -934,4 +934,30 @@ rec {
> [...]
> +      mkdir build
> +      (cd src && python3 lilak.py)
> +      mv build/* ./
> +      # remove timestamp from file
> +      sed -i 's/^\(## *File Version[^,]*\),.*/\1/' fa-IR.aff
> +      runHook postBuild
> +    '';
> +  };

what happened to the meta section, did it get removed by mistake?
