From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sun, 29 Mar 2026 10:10:49 +0000
Message-ID: <390356.rc3005982185@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3005982185
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  meta = {
> +    description = "Open source 3D universe visualization software for desktop and VR with support for more than a billion objects.";
> +    homepage = "https://gaiasky.space";
> +    changelog = "https://codeberg.org/gaiasky/gaiasky/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ reputable2772 ];
> +    platforms = [
> +      "x86_64-linux"

Also add a comment why no aarch64-linux.
