From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Sun, 04 May 2025 08:51:03 +0000
Message-ID: <403417.rc2072559261@nixpkgs.nixlore.dev>
In-Reply-To: <403417.patch.7a550016fe7a@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.patch.7a550016fe7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2072559261
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-LS3pzDIb1G6lrP8lAG/Yd7Zcehjm5/TNEvTI+MnOomk=";
> +  };
> +  cargoHash = "sha256-vpjldD+aVVgCMQ/n+WZDPMMBRFPEeQZa09b45Q3m5UM=";
> +
> +  # TODO updatescript

I'd prefer to have this TODO comment removed or replaced with an official nixpkgs issue that is referenced here.
