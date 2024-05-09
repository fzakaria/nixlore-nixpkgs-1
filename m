From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 11:50:38 +0000
Message-ID: <310156.rc1595345387@nixpkgs.nixlore.dev>
In-Reply-To: <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1595345387
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/halo-dev/halo/releases/download/v${version}/${pname}-${version}.jar";
> +    hash = "sha256-6qgbUXd0E38Rhv0Jf1qP54yJhQiB1a/Jr1FYw3bC4qI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    rsync

Why `rsync`? Isn't `cp` good enough?
