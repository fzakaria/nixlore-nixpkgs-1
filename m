From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm_sensors: fix build, split outputs, modernize and remove perl from library closure
Date: Sun, 12 Jan 2025 17:39:01 +0000
Message-ID: <373242.rc1912499474@nixpkgs.nixlore.dev>
In-Reply-To: <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev> <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242#discussion_r1912499474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -2,41 +2,63 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "lm-sensors";
>      repo = "lm-sensors";
> -    rev = "V${dashedVersion}";
> +    inherit tag;
>      hash = "sha256-9lfHCcODlS7sZMjQhK0yQcCBEoGyZOChx/oM0CU37sY=";
>    };

Please make this patch unconditional
