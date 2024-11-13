From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 15:03:59 +0000
Message-ID: <350777.rc1840521214@nixpkgs.nixlore.dev>
In-Reply-To: <350777.rc1839077009@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.rc1839077009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1840521214
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    exec = "gpclient launch-gui %u";
> +    icon = "gpgui";
> +    categories = [
> +      "Network"
> +      "Dialup"
> +    ];
> +    mimeTypes = [ "x-scheme-handler/globalprotectcallback" ];
> +  };

The packaging for gpclient shows that's not true. The desktop entry file is part of the git repo and not the proprietary release.
