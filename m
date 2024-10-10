From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 10:43:17 +0000
Message-ID: <345554.rc1795182874@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795182874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    hash = "sha256-r5UGoCOzYO/v7cAkbhOmeX7caspues/k/gokuzh1wsU=";
> +    forceFetchGit = true;
> +    fetchLFS = true;
> +  };
> +
> +  strictDeps = true;
> +  # jefferson and ubi_reader is installed via pip upstream, but they are not required in the python env
> +  dontCheckRuntimeDeps = true; # jefferson and ubi_reader is installed via pip upstream, but they are not required in the python env

Why not patch the requirements instead?
