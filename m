From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: init at 1.0.4
Date: Fri, 11 Apr 2025 10:00:22 +0000
Message-ID: <397879.rc2039225246@nixpkgs.nixlore.dev>
In-Reply-To: <397879.rc2039001795@nixpkgs.nixlore.dev>
References: <397879@nixpkgs.nixlore.dev> <397879.rc2039001795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397879#discussion_r2039225246
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  };
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-o21of2eS2KZtg1U1E6RwdaA8jGhEVzg7HkgOv1k5wxI=";
> +
> +  patches = [ ./remove_updater.patch ];

Let me add a comment, I think there was a pr to deal with the issue directly but it is yet to be merged.  #389107
