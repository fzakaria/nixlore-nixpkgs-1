From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-in-blackbox: init at 0.1.1
Date: Fri, 15 Dec 2023 12:20:58 +0000
Message-ID: <268752.rc1427916084@nixpkgs.nixlore.dev>
In-Reply-To: <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
References: <268752@nixpkgs.nixlore.dev> <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268752#discussion_r1427916084
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix b/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    {
> +      owner = "ppvan";
> +      repo = pname;
> +      rev = version;
> +      hash = "sha256-5rvh3qNalpjamcBVQrnAW6GxhwPPlRxP5h045YDqvrM=";
> +    };
> +
> +  patches = [ ./paths.patch ];

patches always need comments, and fetching from upstream is preferable to vendoring, when possible
