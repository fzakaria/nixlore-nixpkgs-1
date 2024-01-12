From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 1.1.11 -> 1.1.12
Date: Fri, 12 Jan 2024 10:20:37 +0000
Message-ID: <280433.rc1450194579@nixpkgs.nixlore.dev>
In-Reply-To: <280433.patch.f356b95c5f85@nixpkgs.nixlore.dev>
References: <280433@nixpkgs.nixlore.dev> <280433.patch.f356b95c5f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280433#discussion_r1450194579
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/arti/default.nix b/pkgs/tools/security/arti/default.nix
> @@ -10,18 +10,18 @@
> [...]
>    src = fetchFromGitLab {
>      domain = "gitlab.torproject.org";
>      group = "tpo";
>      owner = "core";
>      repo = "arti";
>      rev = "arti-v${version}";
> -    sha256 = "sha256-4/qlO+/GY5/U+jEMCuinqAZPyqtBiyaJ4TGkz8JV5AI=";
> +    sha256 = "sha256-cGqeuck/N1IoI400AkuUIkJpAJneJ7T47rfwC/GP62M=";

```suggestion
    hash = "sha256-cGqeuck/N1IoI400AkuUIkJpAJneJ7T47rfwC/GP62M=";
```
