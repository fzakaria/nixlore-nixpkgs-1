From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 13:53:36 +0000
Message-ID: <392837.rc2020164143@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020164143
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,169 @@
> [...]
> +    security.polkit.enable = true;
> +    security.rtkit.enable = true;
> +    services.accounts-daemon.enable = true;
> +    services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
> +    services.libinput.enable = true;
> +    services.upower.enable = true;
> +    # Setup PAM authentication for the `cosmic-greeter` user
> +    security.pam.services.cosmic-greeter = { };

```suggestion
```

Already present in cosmic-greeter module.
