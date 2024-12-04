From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.apt-repo: init at 0-unstable-2023-09-27
Date: Wed, 04 Dec 2024 20:36:58 +0000
Message-ID: <332292.rc1870248105@nixpkgs.nixlore.dev>
In-Reply-To: <332292.rc1706941375@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev> <332292.rc1706941375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292#discussion_r1870248105
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-9PA6AIeMXpaDc9g+rYpzwhf4ts3Xb31rvAUgDebTG4A=";
> +  };
> +  passthru.updateScript = unstableGitUpdater {};
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "apt_repo" ];
> +

Done, thanks for the catch!
