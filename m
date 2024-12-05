From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-vscodeprojects: init at 2.0.1
Date: Thu, 05 Dec 2024 13:08:47 +0000
Message-ID: <348384.rc1871357764@nixpkgs.nixlore.dev>
In-Reply-To: <348384.patch.b4c2d79e0db9@nixpkgs.nixlore.dev>
References: <348384@nixpkgs.nixlore.dev> <348384.patch.b4c2d79e0db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348384#discussion_r1871357764
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunner-vscodeprojects/package.nix b/pkgs/by-name/kr/krunner-vscodeprojects/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "-DBUILD_WITH_QT6=ON"
> +    "-DQT_MAJOR_VERSION=6"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Krunner Plugin which allows you to open your VSCode Project Manager projects";

```suggestion
    description = "Krunner Plugin which allows you to open your VSCode Project Manager projects";
```
