From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-viewer: init at 1.10.0
Date: Sat, 05 Apr 2025 20:16:16 +0000
Message-ID: <394944.rc2029962000@nixpkgs.nixlore.dev>
In-Reply-To: <394944.rc2029960945@nixpkgs.nixlore.dev>
References: <394944@nixpkgs.nixlore.dev> <394944.rc2029960945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394944#discussion_r2029962000
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      qtsvg
> +      wrapQtAppsHook
> +    ]
> +  );
> +
> +  # There are no tests
> +  doCheck = false;
> +

Yup, that should probably work as it's clap. Thanks.
