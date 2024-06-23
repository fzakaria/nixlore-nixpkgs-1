From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Sun, 23 Jun 2024 05:51:39 +0000
Message-ID: <317242.rc1649934181@nixpkgs.nixlore.dev>
In-Reply-To: <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1649934181
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      icon = "antimatter-dimensions";
> +      desktopName = electronAppName;
> +      comment = meta.description;
> +      categories = [ "Game" ];
> +      terminal = false;
> +    })
> +  ];
> +

```suggestion

  passthru.updateScript = unstableGitUpdater {
    hardcodeZeroVersion = true;
  };

```
