From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kde-material-you-colors: init at 1.9.3
Date: Fri, 23 Aug 2024 22:32:42 +0000
Message-ID: <328834.rc1729574152@nixpkgs.nixlore.dev>
In-Reply-To: <328834.rc1727186032@nixpkgs.nixlore.dev>
References: <328834@nixpkgs.nixlore.dev> <328834.rc1727186032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328834#discussion_r1729574152
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kde-material-you-colors/default.nix b/pkgs/development/python-modules/kde-material-you-colors/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    dbus-python
> +    numpy
> +    pillow
> +    materialyoucolor
> +  ];
> +

Well there is no unittests in the repo (or have i missed them?) and it requires KDE desktop environment
