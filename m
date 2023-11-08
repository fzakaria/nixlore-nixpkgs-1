From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvb-apps: init at 1.1.1-unstable-2014-03-21
Date: Wed, 08 Nov 2023 15:45:29 +0000
Message-ID: <266108.rc1386835054@nixpkgs.nixlore.dev>
In-Reply-To: <266108.rc1385322763@nixpkgs.nixlore.dev>
References: <266108@nixpkgs.nixlore.dev> <266108.rc1385322763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266108#discussion_r1386835054
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31196,6 +31196,8 @@ with pkgs;
>      inherit (darwin.apple_sdk_11_0.libs) simd;
>    };
>  
> +  dvb_apps  = callPackage ../applications/video/dvb-apps { };

Sounds good. Note that the previous version of the package was named dvb_apps with an underscore. Probably no one will be affected by changing this to a dash since the package has been gone for three years.
