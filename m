From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary: init at 0.3
Date: Mon, 24 Jun 2024 09:30:05 +0000
Message-ID: <322087.rc1650676472@nixpkgs.nixlore.dev>
In-Reply-To: <322087.rc1650299406@nixpkgs.nixlore.dev>
References: <322087@nixpkgs.nixlore.dev> <322087.rc1650299406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322087#discussion_r1650676472
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  buildInputs = [ libadwaita ];
> +
> +  dependencies = with python3Packages; [ pygobject3 ];
> +
> +  dontWrapGApps = true;
> +  makeWrapperArgs = [ ''''${gappsWrapperArgs[@]}'' ];

this was killing me. thanks lol
