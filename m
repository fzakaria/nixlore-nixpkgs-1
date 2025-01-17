From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.napalm-ros: init at 1.2.6
Date: Fri, 17 Jan 2025 19:46:22 +0000
Message-ID: <374546.rc1920669380@nixpkgs.nixlore.dev>
In-Reply-To: <374546.patch.328fdd6e76f0@nixpkgs.nixlore.dev>
References: <374546@nixpkgs.nixlore.dev> <374546.patch.328fdd6e76f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374546#discussion_r1920669380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napalm/ros.nix b/pkgs/development/python-modules/napalm/ros.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "napalm-automation-community";
> +    repo = "napalm-ros";
> +    tag = version;
> +    hash = "sha256-Fv11Blx44vZZ8NuhQQIFpDr+dH2gDJtQP7b0kAk3U/s=";
> +  };
> +
> +  disabled = pythonAtLeast "3.13";

```suggestion
  pyproject = true;

  disabled = pythonAtLeast "3.13";

  src = fetchFromGitHub {
    owner = "napalm-automation-community";
    repo = "napalm-ros";
    tag = version;
    hash = "sha256-Fv11Blx44vZZ8NuhQQIFpDr+dH2gDJtQP7b0kAk3U/s=";
  };
```
