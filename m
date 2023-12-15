From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Fri, 15 Dec 2023 16:50:10 +0000
Message-ID: <273641.rc1428200392@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1428056190@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1428056190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1428200392
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      version = "1.1.0";
> +      release = "RC0";
> +      branch = "1.1.0";
> +      rev = "1909";
> +      sha256 = "sha256-AvucduVraSlTXT8Hnpgh9i5Tsxji++vgjAJX1ZFnMs4=";
> +    };
> +  };
> +  versionInfo = if old then versionTable.old else versionTable.new;

I think the old version should be kept (as I don't need a specific version)
