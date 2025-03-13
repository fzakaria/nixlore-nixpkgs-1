From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.youtube-chat: refactor
Date: Thu, 13 Mar 2025 07:33:10 +0000
Message-ID: <388473.rc1992937603@nixpkgs.nixlore.dev>
In-Reply-To: <388473.patch.15abd7c21430@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev> <388473.patch.15abd7c21430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473#discussion_r1992937603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
> @@ -87,7 +87,7 @@ lib.makeOverridable (
>                  "PATH"
>                  ":"
>                ]
> -              ++ (map lib.makeBinPath runtime-dependencies)
> +              ++ lib.makeBinPath runtime-dependencies

```suggestion
```
