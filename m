From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Thu, 06 Nov 2025 10:04:22 +0000
Message-ID: <401730.rc2498319177@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2217352103@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2217352103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2498319177
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/setup-hook.sh b/pkgs/development/python-modules/rospkg/setup-hook.sh
> @@ -0,0 +1 @@
> +export ROS_OS_OVERRIDE=nixos

Then why not simply setting
```nix
preCheck = ''
  export ROS_OS_OVERRIDE=nixos
'';
(or `preBuild` maybe)?
