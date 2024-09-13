From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Fri, 13 Sep 2024 21:58:47 +0000
Message-ID: <341078.rc1759558171@nixpkgs.nixlore.dev>
In-Reply-To: <341078.patch.37ffee83aeea@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev> <341078.patch.37ffee83aeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#discussion_r1759558171
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  npmBuildScript = "compile";
> +
> +  buildInputs = [
> +    cairo
> +    pango
> +  ];
> +  nativeBuildInputs = [ pkg-config ];

Is this necessary? I can't find any references to it in the upstream source, though maybe I didn't look deep enough into its dependencies.
