From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j-mc-2-obj: init at 126
Date: Thu, 24 Oct 2024 07:43:37 +0000
Message-ID: <323556.rc1814441213@nixpkgs.nixlore.dev>
In-Reply-To: <323556.patch.e5d0a078a547@nixpkgs.nixlore.dev>
References: <323556@nixpkgs.nixlore.dev> <323556.patch.e5d0a078a547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323556#discussion_r1814441213
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jmc2obj";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-HVY99dWQ8hHMzY5okABa+MW4+L4OYhsTBmScO6hjJC0=";
> +  };
> +
> +  mvnHash = "sha256-UGKDrrfoVnHe8rHOm1/NU38vNkSIpQbEnkF3yQVdGqM=";

hash does not match
