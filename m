From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Fri, 07 Nov 2025 09:29:30 +0000
Message-ID: <401730.rc2502338628@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2217352103@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2217352103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2502338628
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/setup-hook.sh b/pkgs/development/python-modules/rospkg/setup-hook.sh
> @@ -0,0 +1 @@
> +export ROS_OS_OVERRIDE=nixos

I have now tried both methods, but neither works. setupHook seems to be common practice, and I honestly don't understand why people are so reluctant to use it here.
