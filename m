From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic: geoclue2 fixes
Date: Sun, 15 Jun 2025 10:35:48 +0000
Message-ID: <415901.rc2147521673@nixpkgs.nixlore.dev>
In-Reply-To: <415901.rc2146549542@nixpkgs.nixlore.dev>
References: <415901@nixpkgs.nixlore.dev> <415901.rc2146549542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415901#discussion_r2147521673
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -141,6 +141,7 @@ in
>      services.accounts-daemon.enable = true;
>      services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
>      services.geoclue2.enable = true;
> +    services.geoclue2.agentWhitelist = [ "geoclue-demo-agent" ];
>      services.geoclue2.enableDemoAgent = false;

I think you still need a comment here above these two lines. People would not like to see changes here -> navigate to geoclue2 module -> check git blame -> see relevant commit message, or see changes here -> navigate to this PR -> check another commit -> see relevant commit message.
