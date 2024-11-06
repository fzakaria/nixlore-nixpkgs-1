From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: fix build; openvdb_11: init at 11.0.0
Date: Wed, 06 Nov 2024 22:30:50 +0000
Message-ID: <354095.rc1831790706@nixpkgs.nixlore.dev>
In-Reply-To: <354095.patch.13af81da96c4@nixpkgs.nixlore.dev>
References: <354095@nixpkgs.nixlore.dev> <354095.patch.13af81da96c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354095#discussion_r1831790706
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/11.nix b/pkgs/development/libraries/openvdb/11.nix
> @@ -0,0 +1,19 @@
> [...]
> +    repo = "openvdb";
> +    rev = "v${version}";
> +    sha256 = "sha256-wDDjX0nKZ4/DIbEX33PoxR43dJDj2NF3fm+Egug62GQ=";
> +  };
> +  meta = old.meta // {
> +    license = lib.licenses.mpl20;
> +  };
> +})

I’m also fine just inlining this override in blender only, not sure which is better.
