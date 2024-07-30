From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsd-finger: adopt and refactor
Date: Tue, 30 Jul 2024 02:22:20 +0000
Message-ID: <330877.rc1696183352@nixpkgs.nixlore.dev>
In-Reply-To: <330877.rc1695529790@nixpkgs.nixlore.dev>
References: <330877@nixpkgs.nixlore.dev> <330877.rc1695529790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330877#discussion_r1696183352
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsd-finger/package.nix b/pkgs/by-name/bs/bsd-finger/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +        }
> +        .${buildProduct};
> +    in
> +    ''
> +      mkdir -p $out/${bindir} $out/man/${mandir}
> +    '';
> +
> +  postInstall = lib.optionals (buildProduct == "daemon") ''

D'oh!
