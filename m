From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Thu, 04 Jan 2024 20:05:58 +0000
Message-ID: <276491.rc1442203561@nixpkgs.nixlore.dev>
In-Reply-To: <276491.rc1436151627@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.rc1436151627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1442203561
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "colstr";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitea {
> +    domain = "git.sleeping.town";
> +    owner = "wonder";
> +    repo = "colstr";
> +    rev = version;

rec is slightly more practical.
finalAttrs is better structured and in line with the Nixpkgs design principles.
