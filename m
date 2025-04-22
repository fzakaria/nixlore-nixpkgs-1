From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] greetd.qtgreet: init at 2.0.3.95
Date: Tue, 22 Apr 2025 01:47:13 +0000
Message-ID: <400619.rc2053189750@nixpkgs.nixlore.dev>
In-Reply-To: <400619.patch.b1ed2993a72e@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev> <400619.patch.b1ed2993a72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619#discussion_r2053189750
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfl-applications/package.nix b/pkgs/by-name/df/dfl-applications/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  meta = {
> +    description = "";

Need description
