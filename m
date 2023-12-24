From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grmon: init at 0.1
Date: Sun, 24 Dec 2023 21:16:19 +0000
Message-ID: <273494.rc1435880053@nixpkgs.nixlore.dev>
In-Reply-To: <273494.rc1435865729@nixpkgs.nixlore.dev>
References: <273494@nixpkgs.nixlore.dev> <273494.rc1435865729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273494#discussion_r1435880053
X-GitHub-Login: SuperSandro2000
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

I couldn't find an example on search.nixos.org where that works but let's give it a try
