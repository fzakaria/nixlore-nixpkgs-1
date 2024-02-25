From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Sun, 25 Feb 2024 17:39:46 +0000
Message-ID: <289111.rc1501865357@nixpkgs.nixlore.dev>
In-Reply-To: <289111.rc1501862765@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev> <289111.rc1501862765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#discussion_r1501865357
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptouch-driver/package.nix b/pkgs/by-name/pt/ptouch-driver/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    automake
> +    foomatic-db-engine
> +    patchPpdFilesHook
> +    (perl.withPackages (pp: with pp; [ XMLLibXML ]))
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs .

`./foomaticalize` should suffice.
