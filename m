From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sun, 25 Feb 2024 13:16:35 +0000
Message-ID: <278374.rc1501819547@nixpkgs.nixlore.dev>
In-Reply-To: <278374.rc1501808739@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.rc1501808739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1501819547
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +    qtbase
> +    qtdeclarative
> +    ubports-click
> +    upower
> +  ];
> +
> +  # QML components and schemas the wrapper needs
> +  propagatedBuildInputs = [

Considering the dependency of external plugins, I think this solution makes sense
