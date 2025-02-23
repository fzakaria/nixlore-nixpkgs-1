From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sun, 23 Feb 2025 19:40:37 +0000
Message-ID: <384329.rc1966865761@nixpkgs.nixlore.dev>
In-Reply-To: <384329.patch.3e0553a4c994@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.patch.3e0553a4c994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966865761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "multivolume";
> +    rev = "v${version}";
> +    hash = "sha256-7gjfF7biQZOcph2dfwi2ouDn/uIYik/KBQ0k6u5Ne+Q=";
> +  };
> +
> +  postPatch = ''
> +    # Fix typo: `tools` -> `tool`
> +    # (upstream PR: https://codeberg.org/miurahr/multivolume/pulls/9)

```suggestion
    # upstream PR: https://codeberg.org/miurahr/multivolume/pulls/9
```
