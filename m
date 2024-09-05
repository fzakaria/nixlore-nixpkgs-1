From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-lemonlime: init at 0.3.5
Date: Thu, 05 Sep 2024 01:44:10 +0000
Message-ID: <329904.rc1744696336@nixpkgs.nixlore.dev>
In-Reply-To: <329904.patch.e860604f344f@nixpkgs.nixlore.dev>
References: <329904@nixpkgs.nixlore.dev> <329904.patch.e860604f344f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329904#discussion_r1744696336
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-lemonlime/package.nix b/pkgs/by-name/pr/project-lemonlime/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-h/aE1+ED+RkXqFcsb23rboA+Dd7kiom3XiIRqb4oYkQ=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qt5.wrapQtAppsHook

Qt 6 should be preferred if there are no issues with it. Upstream provided https://github.com/Project-LemonLime/Project_LemonLime/blob/master/CMakeLists.txt#L47

(Also qt6.qtwayland!)
