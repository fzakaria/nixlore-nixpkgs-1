From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applet-window-buttons6: init at 0.13.0
Date: Sat, 20 Jul 2024 15:17:09 +0000
Message-ID: <328324.rc1685466996@nixpkgs.nixlore.dev>
In-Reply-To: <328324.patch.595151c300fb@nixpkgs.nixlore.dev>
References: <328324@nixpkgs.nixlore.dev> <328324.patch.595151c300fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328324#discussion_r1685466996
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -61,6 +61,7 @@
>        libmediawiki = null;
>  
>        alpaka = self.callPackage ./misc/alpaka {};
> +      applet-window-buttons = self.callPackage ./third-party/applet-window-buttons {};

Maybe rename to `applet-window-buttons6`, to match upstream?
