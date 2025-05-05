From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown: init at 0.1.1
Date: Mon, 05 May 2025 00:15:13 +0000
Message-ID: <404236.rc2072752547@nixpkgs.nixlore.dev>
In-Reply-To: <404236.patch.df62b6436f73@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev> <404236.patch.df62b6436f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236#discussion_r2072752547
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/all-packages.nix b/pkgs/tools/text/all-packages.nix
> @@ -0,0 +1,3 @@
> +{ callPackage }: {
> +  markitdown = callPackage ./markitdown { };
> +}

yeah, we don't do this anymore. The markitdown file should be put in `by-name` instead.
