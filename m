From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-lemonlime: init at 0.3.5
Date: Thu, 22 Aug 2024 09:29:17 +0000
Message-ID: <329904.rc1726698756@nixpkgs.nixlore.dev>
In-Reply-To: <329904.patch.e860604f344f@nixpkgs.nixlore.dev>
References: <329904@nixpkgs.nixlore.dev> <329904.patch.e860604f344f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329904#discussion_r1726698756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-lemonlime/package.nix b/pkgs/by-name/pr/project-lemonlime/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libsForQt5.qtbase
> +    libsForQt5.qt5.qttools
> +  ];
> +
> +  meta = {

homepage is missing
