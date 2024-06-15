From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Sat, 15 Jun 2024 04:14:21 +0000
Message-ID: <319239.rc1640741983@nixpkgs.nixlore.dev>
In-Reply-To: <319239.rc1639430881@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev> <319239.rc1639430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#discussion_r1640741983
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pythonPath = "resources/lib";
> +    updateScript = addonUpdateScript {
> +      attrPath = "kodi.packages.upnext";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://kodi.wiki/view/Add-on:Up_Next";

update this and i think we're good to merge! thanks everyone
