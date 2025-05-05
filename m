From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Mon, 05 May 2025 21:40:12 +0000
Message-ID: <403417.rc2074239542@nixpkgs.nixlore.dev>
In-Reply-To: <403417.rc2072559261@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.rc2072559261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2074239542
X-GitHub-Login: nicolas-goudry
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

Wouldn’t `passthru.updateScript = nix-update-script { };` be enough?
