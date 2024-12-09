From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertabeditor: init at 2.0.21
Date: Mon, 09 Dec 2024 21:49:55 +0000
Message-ID: <363611.rc1876812559@nixpkgs.nixlore.dev>
In-Reply-To: <363611.rc1876773355@nixpkgs.nixlore.dev>
References: <363611@nixpkgs.nixlore.dev> <363611.rc1876773355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363611#discussion_r1876812559
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powertabeditor/package.nix b/pkgs/by-name/po/powertabeditor/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "View and edit guitar tablature";
> +    homepage = "https://powertab.github.io/";
> +    changelog = "https://github.com/powertab/powertabeditor/blob/${finalAttrs.src.rev}/CHANGELOG.md";

Nope, it's all done in a [local scope](https://github.com/NixOS/nixpkgs/blob/1434a1b1d4f9bf1da83375479be355494afd8478/pkgs/build-support/fetchgithub/default.nix#L67) :(
