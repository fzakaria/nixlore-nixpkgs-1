From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.37
Date: Fri, 09 May 2025 12:52:19 +0000
Message-ID: <356035.rc2081606806@nixpkgs.nixlore.dev>
In-Reply-To: <356035.patch.be117c4c51c2@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev> <356035.patch.be117c4c51c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035#discussion_r2081606806
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amulet-map-editor/package.nix b/pkgs/by-name/am/amulet-map-editor/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      sphinx-rtd-theme
> +    ];
> +  };
> +
> +  pythonRelaxDeps = [ "platformdirs" ];
> +
> +  preBuild = ''
> +    export HOME=$(mktemp -d)

Same here
