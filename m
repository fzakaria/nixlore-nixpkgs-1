From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hauk: init at 1.7.0
Date: Mon, 10 Mar 2025 23:10:23 +0000
Message-ID: <377050.rc1988137961@nixpkgs.nixlore.dev>
In-Reply-To: <377050.patch.fbf3d2edf784@nixpkgs.nixlore.dev>
References: <377050@nixpkgs.nixlore.dev> <377050.patch.fbf3d2edf784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377050#discussion_r1988137961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hauk/package.nix b/pkgs/by-name/ha/hauk/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "Hauk";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-h5OXAFkaQ1nmeF6AjFQ81JCD8mZCIZAPz0JEK9cwghI=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +

Those should be skipped automatically if the relevant files don't exist.
