From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sat, 10 May 2025 06:51:04 +0000
Message-ID: <405548.rc2082976154@nixpkgs.nixlore.dev>
In-Reply-To: <405548.rc2082555130@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev> <405548.rc2082555130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#discussion_r2082976154
X-GitHub-Login: FliegendeWurst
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

And can you add `nativeCheckInputs = [ pytestCheckHook ]` (if they use pytest)? I see that some repos have a test suite.
