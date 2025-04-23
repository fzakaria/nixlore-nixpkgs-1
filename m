From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Wed, 23 Apr 2025 09:50:21 +0000
Message-ID: <400606.rc2055685997@nixpkgs.nixlore.dev>
In-Reply-To: <400606.rc2055658278@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev> <400606.rc2055658278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#discussion_r2055685997
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ruby,
> +  doxygen,
> +  graphviz,
> +}:
> +let
> +  version = "4.1.1";
> +  tag_version = "${lib.versions.major version}_${version}";
> +in

done
