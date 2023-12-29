From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mkdocs-include-markdown-plugin: init at 6.0.4
Date: Fri, 29 Dec 2023 14:02:35 +0000
Message-ID: <277351.rc1438267931@nixpkgs.nixlore.dev>
In-Reply-To: <277351.r1799015054@nixpkgs.nixlore.dev>
References: <277351@nixpkgs.nixlore.dev> <277351.r1799015054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277351#discussion_r1438267931
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix b/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "mondeja";
> +    repo = "mkdocs-include-markdown-plugin";
> +    rev = "v${version}";
> +    sha256 = "sha256-wHaDvF+QsEa3G5+q1ZUQQpVmwy+oRsSEq2qeJIJjFeY=";
> +  };
> +
> +  pyproject = true;
> +  doCheck = false;

Specify on a comment above why the checks are disabled. The repo contains tests.
