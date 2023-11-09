From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Thu, 09 Nov 2023 23:12:27 +0000
Message-ID: <264716.rc1388689658@nixpkgs.nixlore.dev>
In-Reply-To: <264716.rc1387899550@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.rc1387899550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1388689658
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    # Needed for setuptools-scm to detect version
> +    leaveDotGit = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools-scm
> +    git
> +  ];

I have committed and squashed your changes
