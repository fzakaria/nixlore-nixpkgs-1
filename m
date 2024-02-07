From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: init at unstable-2023-02-21
Date: Wed, 07 Feb 2024 12:21:40 +0000
Message-ID: <286973.rc1481390269@nixpkgs.nixlore.dev>
In-Reply-To: <286973.patch.c84f56805c73@nixpkgs.nixlore.dev>
References: <286973@nixpkgs.nixlore.dev> <286973.patch.c84f56805c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286973#discussion_r1481390269
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clight-gui.nix b/pkgs/applications/misc/clight/clight-gui.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "29e7216bfcc68135350a695ce446134bcb0463a6";
> +    hash = "sha256-U4vaMwnVDZnYLc+K3/yD81Q1vyBL8uSrrhOHbjbox5U=";
> +  };
> +
> +  buildInputs = [ qtbase qtcharts ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +
> +  preConfigure = "cd src";

```  sourceRoot = "${src.name}/src";```?
