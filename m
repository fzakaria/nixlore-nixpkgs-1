From: "Tibso" <Tibso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sat, 10 May 2025 13:20:41 +0000
Message-ID: <405548.rc2083145031@nixpkgs.nixlore.dev>
In-Reply-To: <405548.rc2082555130@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev> <405548.rc2082555130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#discussion_r2083145031
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      };
> +    }))
> +  ];
> +
> +  meta = {
> +    description = "Python library for reading and writing the Minecraft save formats";
> +    homepage = "https://www.amuletmc.com/";
> +    license = with lib.licenses; [ amulet ];

I've only added `pytestCheckHook` for the application because this is the only one that doesn't fail.
The modules tests appear to have some issues.
If this is really necessary to have these tests than I'll look into it, but I've never tinkered with tests before so it might take a while.
