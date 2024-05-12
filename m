From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uxsim: init at 1.1.1
Date: Sun, 12 May 2024 20:49:35 +0000
Message-ID: <305902.rc1597711751@nixpkgs.nixlore.dev>
In-Reply-To: <305902.patch.edccb3a4bd52@nixpkgs.nixlore.dev>
References: <305902@nixpkgs.nixlore.dev> <305902.patch.edccb3a4bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305902#discussion_r1597711751
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uxsim/default.nix b/pkgs/development/python-modules/uxsim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pillow,
> +  pyqt5,
> +  scipy,
> +  tqdm,
> +}:
> +buildPythonPackage rec {
> +  pname = "uxsim";
> +  version = "1.1.1";

1.3 is out, but can be done as separate PR
