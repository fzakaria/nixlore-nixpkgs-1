From: "Raroh73" <Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commafeed: init at 4.3.3
Date: Fri, 26 Apr 2024 15:30:11 +0000
Message-ID: <304257.rc1581199736@nixpkgs.nixlore.dev>
In-Reply-To: <304257.rc1580052207@nixpkgs.nixlore.dev>
References: <304257@nixpkgs.nixlore.dev> <304257.rc1580052207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304257#discussion_r1581199736
X-GitHub-Login: Raroh73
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

I moved everything to ``package.nix``. After your comment I came to the conclusion that using separate files in this package doesn't give anything special. 1 file is simpler.
