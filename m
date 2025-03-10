From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 12:04:16 +0000
Message-ID: <388609.rc1987152743@nixpkgs.nixlore.dev>
In-Reply-To: <388609.rc1987041729@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev> <388609.rc1987041729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609#discussion_r1987152743
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Bn57hHuW1yGxBBSiqXCIAbhB5ayY9TvZ8Mfn8I47y8E=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    dbus-python
> +    pygobject3
> +  ];

Fixed, I always misunderstood `propagatedBuildInputs` for `dependencies`.

Thanks
