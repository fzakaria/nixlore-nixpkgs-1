From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-twister: init at 1.0.0
Date: Sun, 04 May 2025 07:26:44 +0000
Message-ID: <403332.rc2072542204@nixpkgs.nixlore.dev>
In-Reply-To: <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
References: <403332@nixpkgs.nixlore.dev> <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403332#discussion_r2072542204
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.taler.net/twister.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-NyNULsvGEIa+cWX0WwegV9AjZj9HJkLHJrk2wOdORKs=";
> +  };
> +
> +  postPatch = ''

Don't know what's the effect of this. Please add comment above.
