From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waylyrics: unstable-2023-05-14 -> 0.2.4
Date: Fri, 09 Feb 2024 13:41:46 +0000
Message-ID: <287475.rc1484331763@nixpkgs.nixlore.dev>
In-Reply-To: <287475.patch.7b1506bb9b7e@nixpkgs.nixlore.dev>
References: <287475@nixpkgs.nixlore.dev> <287475.patch.7b1506bb9b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287475#discussion_r1484331763
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/waylyrics/default.nix b/pkgs/applications/audio/waylyrics/default.nix
> @@ -1,59 +1,57 @@
> [...]
> -      type = "Application";
> -      icon = "io.poly000.waylyrics";
> -      desktopName = "Waylyrics";
> -      terminal = false;
> -      categories = [ "Audio" "AudioVideo" ];
> -    })
> -  ];
> +  env.WAYLYRICS_THEME_PRESETS_DIR = "${placeholder "out"}/share/waylyrics/themes";

```suggestion
```

Use the value directly.
