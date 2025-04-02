From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic[-greeter]: minor corrections
Date: Wed, 02 Apr 2025 20:01:08 +0000
Message-ID: <395521.rc2025502102@nixpkgs.nixlore.dev>
In-Reply-To: <395521.rc2025157351@nixpkgs.nixlore.dev>
References: <395521@nixpkgs.nixlore.dev> <395521.rc2025157351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395521#discussion_r2025502102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -59,7 +59,7 @@ in
>        createHome = true;
>        group = "cosmic-greeter";
>      };
> -    # Setup PAM authentication for the `cosmic-greeter` user
> +    # Required for authentification

Definitely. Fixed.
