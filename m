From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cavalier: 2023.01.29 -> 2024.1.0, refactor
Date: Thu, 22 Feb 2024 20:43:03 +0000
Message-ID: <285967.rc1499911966@nixpkgs.nixlore.dev>
In-Reply-To: <285967.patch.bcb5851458a0@nixpkgs.nixlore.dev>
References: <285967@nixpkgs.nixlore.dev> <285967.patch.bcb5851458a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285967#discussion_r1499911966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavalier/package.nix b/pkgs/by-name/ca/cavalier/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  runtimeDeps = [

Do we really need those in LD_LIBRARY_PATH or does it work without them?
