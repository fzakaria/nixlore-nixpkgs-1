From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] majima: init at 0.4.0
Date: Fri, 01 Dec 2023 10:38:06 +0000
Message-ID: <269405.rc1411914902@nixpkgs.nixlore.dev>
In-Reply-To: <269405.patch.7601067f3034@nixpkgs.nixlore.dev>
References: <269405@nixpkgs.nixlore.dev> <269405.patch.7601067f3034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269405#discussion_r1411914902
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/majima/package.nix b/pkgs/by-name/ma/majima/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +  cargoHash = "sha256-zMQO6McnnGbp52A9n/h6yZTU9VH7vak2TSP0HLqDlKw=";
> +
> +  meta = {
> +    description = "Generate random usernames quickly and in various formats.";
> +    homepage = "https://majima.matte.fyi/";
> +    maintainers = [ lib.maintainers.ufUNnxagpM ];
> +    license = lib.licenses.mit;
> +  };

Set meta.mainProgram.
