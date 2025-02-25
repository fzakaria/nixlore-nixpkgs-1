From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddm: init at 3.0.2
Date: Tue, 25 Feb 2025 22:05:22 +0000
Message-ID: <385063.rc1970608560@nixpkgs.nixlore.dev>
In-Reply-To: <385063.patch.e31fc8776862@nixpkgs.nixlore.dev>
References: <385063@nixpkgs.nixlore.dev> <385063.patch.e31fc8776862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385063#discussion_r1970608560
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddm/package.nix b/pkgs/by-name/dd/ddm/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      exec = "ddm";
> +      terminal = false;
> +      icon = "ddm";
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A Tabletop Yugioh Experience";

Thanks! Had that committed locally, but forgot to push until you mentioned it.
