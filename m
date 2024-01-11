From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grmon: init at 0.1
Date: Thu, 11 Jan 2024 16:45:22 +0000
Message-ID: <273494.rc1449131731@nixpkgs.nixlore.dev>
In-Reply-To: <273494.rc1435865729@nixpkgs.nixlore.dev>
References: <273494@nixpkgs.nixlore.dev> <273494.rc1435865729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273494#discussion_r1449131731
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grmon/package.nix b/pkgs/by-name/gr/grmon/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Command line monitoring for goroutines";
> +    longDescription = ''
> +      grmon allows interactive monitoring of goroutines. To use it, instrument your Go code following
> +      the [usage description of the project](https://github.com/bcicen/grmon?tab=readme-ov-file#usage).

Found a proof that markdown works ^ ^ https://github.com/NixOS/nixpkgs/pull/280291
