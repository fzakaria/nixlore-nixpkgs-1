From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] defold: init at 1.9.8
Date: Mon, 15 Sep 2025 06:42:41 +0000
Message-ID: <390803.rc2348017373@nixpkgs.nixlore.dev>
In-Reply-To: <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev> <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803#discussion_r2348017373
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.zip";
> +    hash = "sha256-Pn7jNw8oFZfgn5vHuJ3H9n+6YQ9cTev9ntDFrCiJI9s=";
> +  };
> +
> +  # https://github.com/defold/defold/blob/67542769598a1b794877c96f740f3f527f63f491/editor/src/clj/editor/app_view.clj#L2748
> +  desktopItem = makeDesktopItem {

use copyDesktopItems and desktopItems
