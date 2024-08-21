From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-lemonlime: init at 0.3.5
Date: Wed, 21 Aug 2024 00:58:17 +0000
Message-ID: <329904.rc1724147202@nixpkgs.nixlore.dev>
In-Reply-To: <329904.rc1724145589@nixpkgs.nixlore.dev>
References: <329904@nixpkgs.nixlore.dev> <329904.rc1724145589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329904#discussion_r1724147202
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project_lemonlime/package.nix b/pkgs/by-name/pr/project_lemonlime/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libsForQt5.qtbase
> +    libsForQt5.qt5.qttools
> +  ];
> +
> +  meta = {

No sure what to set
