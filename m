From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Fri, 06 Dec 2024 10:22:16 +0000
Message-ID: <360031.rc1872998384@nixpkgs.nixlore.dev>
In-Reply-To: <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.patch.931f75bf1d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1872998384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
> @@ -1,6 +1,7 @@
>  #!/usr/bin/env nix-shell
>  # ! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
>  import os
> +import pprint

```suggestion
```
