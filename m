From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etesync-dav: remove pinned dependencies
Date: Sat, 04 Nov 2023 19:43:31 +0000
Message-ID: <265497.rc1382449462@nixpkgs.nixlore.dev>
In-Reply-To: <265497.patch.5e1d65eb9cff@nixpkgs.nixlore.dev>
References: <265497@nixpkgs.nixlore.dev> <265497.patch.5e1d65eb9cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265497#discussion_r1382449462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -5,56 +5,7 @@
> [...]
> -          inherit version;
> -          hash = "sha256-uGP4/wV8UiFktgZ8niiwQRYbS+W6TQ2s7qpQoWOCLTw=";
> -        };
> -      });
> -    };
> -  };
> -in python.pkgs.buildPythonApplication rec {
> +}: python3.pkgs.buildPythonApplication rec {

Small nit to be more consistent with other expressions. Otherwise LGTM
```suggestion
}: 

python3.pkgs.buildPythonApplication rec {
```
