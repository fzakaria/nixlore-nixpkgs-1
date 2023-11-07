From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvb-apps: init at 1.1.1-unstable-2014-03-21
Date: Tue, 07 Nov 2023 17:53:58 +0000
Message-ID: <266108.rc1385322763@nixpkgs.nixlore.dev>
In-Reply-To: <266108@nixpkgs.nixlore.dev>
References: <266108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266108#discussion_r1385322763
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31196,6 +31196,8 @@ with pkgs;
>      inherit (darwin.apple_sdk_11_0.libs) simd;
>    };
>  
> +  dvb_apps  = callPackage ../applications/video/dvb-apps { };

Please move the package to `pkgs/by-name/dv/dvb-apps/package.nix` and drop this line, thanks.
