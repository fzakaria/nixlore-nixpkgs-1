From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.lifxlan: init at 1.2.8-unstable-2025-01-07
Date: Mon, 24 Mar 2025 08:48:58 +0000
Message-ID: <335445.rc2009726400@nixpkgs.nixlore.dev>
In-Reply-To: <335445.patch.4c39e5d8f37e@nixpkgs.nixlore.dev>
References: <335445@nixpkgs.nixlore.dev> <335445.patch.4c39e5d8f37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335445#discussion_r2009726400
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7658,6 +7658,8 @@ self: super: with self; {
>      inherit (pkgs) libvirt;
>    };
>  
> +  lifxlan = callPackage ../development/python-modules/lifxlan { };

This is not sorted correctly.
