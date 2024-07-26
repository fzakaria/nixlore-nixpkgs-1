From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Fri, 26 Jul 2024 21:53:42 +0000
Message-ID: <328669.rc1693635953@nixpkgs.nixlore.dev>
In-Reply-To: <328669.patch.3b04bffbd541@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.patch.3b04bffbd541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693635953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./0000-remove-frontend-download.patch
> +    ./0001-add-junixsocket.patch
> +  ];
> +
> +  mvnHash = "sha256-o5+R9dWRMSDRGvz/7v7KPM9VPpO6wu43kSpGs9zGfuM=";

We probably want to set mvnJdk to jre_headless
