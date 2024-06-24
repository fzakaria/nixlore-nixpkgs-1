From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Mon, 24 Jun 2024 19:31:54 +0000
Message-ID: <317242.rc1651523175@nixpkgs.nixlore.dev>
In-Reply-To: <317242.rc1649932894@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.rc1649932894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1651523175
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, lib
> +, makeDesktopItem
> +, writeScriptBin
> +, electronAppName ? "Antimatter Dimensions"
> +}:
> +
> +let
> + dummyElectronApp = ./app.js;

Ok, let's make that clear in the comments, and please also mention that if in future this issue is resolved upstream, this workaround is to be removed.
