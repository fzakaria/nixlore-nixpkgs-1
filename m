From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commafeed: init at 4.3.3
Date: Thu, 25 Apr 2024 19:55:42 +0000
Message-ID: <304257.rc1580052207@nixpkgs.nixlore.dev>
In-Reply-To: <304257@nixpkgs.nixlore.dev>
References: <304257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304257#discussion_r1580052207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commafeed/common.nix b/pkgs/by-name/co/commafeed/common.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "commafeed";
> +    rev = version;
> +    hash = "sha256-y0gTmtlDg7sdunG1ne/3WkFx2KQkTGRlfYpXBHFFh2o=";
> +  };
> +
> +  npmDepsHash = "sha256-fye7MPWXUeFCMgcnesspd1giGG/ZldiOv00fjtXZSb4=";
> +
> +  mvnHash = "sha256-YnEDJf4GeyiXxOh8tZZTZdLOJrisG6lmShXU97ueGNE=";

It would probably be easier and simpler if the hashes where at the specific package and the src is just inherited from the main package into the frontent.
