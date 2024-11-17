From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 17 Nov 2024 02:52:16 +0000
Message-ID: <265771.rc1845277768@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1845277768
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,186 @@
> [...]
> +        "InstantMessaging"
> +        "Chat"
> +      ];
> +      mimeTypes = [ "x-scheme-handler/discord" ];
> +      startupWMClass = "Dorion";
> +      terminal = false;
> +    })
> +  ];

ditto -- though, you may still want to final one as Tauri's generated .desktop files may be lacking in metainfo. See https://github.com/NixOS/nixpkgs/blob/cd43d6867192ddfb98ba106065a89790e2722b3f/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix#L75-L89 for example
