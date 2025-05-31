From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daikhan: init at 0.1-alpha4
Date: Sat, 31 May 2025 19:30:24 +0000
Message-ID: <412742.rc2118184972@nixpkgs.nixlore.dev>
In-Reply-To: <412742.patch.8ed6873a985c@nixpkgs.nixlore.dev>
References: <412742@nixpkgs.nixlore.dev> <412742.patch.8ed6873a985c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412742#discussion_r2118184972
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonOption "profile" "stable")
> +  ];
> +
> +  meta = {
> +    description = "A media player for the modern desktop";

Done.
