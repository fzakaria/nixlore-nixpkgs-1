From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 18:04:14 +0000
Message-ID: <325630.rc1676871539@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676871539
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +, enableMiscellaneous ? true
> +, enableOpenMP ? false
> +, enablePython ? true
> +, extraPythonPackages ? ps: with ps; [ ]
> +, enableRemote ? true
> +, enableSAR ? true
> +, enableSegmentation ? true
> +, enableStereoProcessing ? true

@SuperSandro2000  I have made some changes just to allow for optional arguments for each module in OTB.
