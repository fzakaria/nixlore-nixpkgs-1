From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 16 Jan 2024 11:15:32 +0000
Message-ID: <273641.rc1453283799@nixpkgs.nixlore.dev>
In-Reply-To: <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1453283799
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  preConfigure = ''
> +    cd build_XX
> +  '';
> +
> +  nativeBuildInputs = with libsForQt5; [
> +    qmake
> +    wrapQtAppsHook
> +  ];

```suggestion
  nativeBuildInputs = [
    qmake
  ];
```
