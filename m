From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopy: init at 2.0.0
Date: Fri, 04 Jul 2025 14:34:23 +0000
Message-ID: <421614.rc2185520270@nixpkgs.nixlore.dev>
In-Reply-To: <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
References: <421614@nixpkgs.nixlore.dev> <421614.patch.050b2a1f1ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421614#discussion_r2185520270
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopy/package.nix b/pkgs/by-name/sc/scopy/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    in
> +    "${src}/${base}.AppImage";
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit pname;
> +    inherit version;
> +    inherit src;

This also seems to be a stylistic decision?
