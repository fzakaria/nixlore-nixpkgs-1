From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] warp: 0.7.0 -> 0.8.1
Date: Sat, 08 Feb 2025 20:49:37 +0000
Message-ID: <374892.rc1947946058@nixpkgs.nixlore.dev>
In-Reply-To: <374892.patch.d7bdd13dc39f@nixpkgs.nixlore.dev>
References: <374892@nixpkgs.nixlore.dev> <374892.patch.d7bdd13dc39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374892#discussion_r1947946058
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/warp/default.nix b/pkgs/applications/networking/warp/default.nix
> @@ -68,22 +57,16 @@ stdenv.mkDerivation rec {
> [...]
> +    gtk4
> +    libadwaita
> +    zbar
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-bad
> +  ]);

Was this formatting change intended? This breaks both the nixfmt job and the cherry-pick job.
