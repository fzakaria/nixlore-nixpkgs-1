From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: init at 1.0.4
Date: Sun, 30 Jun 2024 00:04:24 +0000
Message-ID: <298173.rc1660042868@nixpkgs.nixlore.dev>
In-Reply-To: <298173.rc1660042402@nixpkgs.nixlore.dev>
References: <298173@nixpkgs.nixlore.dev> <298173.rc1660042402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298173#discussion_r1660042868
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +in crystal.buildCrystalPackage {
> +
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "phil294";
> +    repo = "AHK_X11";
> +    rev = "047a89722f9680b2b753dee59e74a2d05e746849"; # version;

See the comment following the definition of `version`. This is an untagged version. The latest tagged version does not build.
