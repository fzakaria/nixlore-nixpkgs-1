From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pq-cli: init at 1.0.2-unstable-2024-07-15
Date: Wed, 22 Jan 2025 17:20:36 +0000
Message-ID: <374764.rc1925695224@nixpkgs.nixlore.dev>
In-Reply-To: <374764.patch.ee86d16ee2b8@nixpkgs.nixlore.dev>
References: <374764@nixpkgs.nixlore.dev> <374764.patch.ee86d16ee2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374764#discussion_r1925695224
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    urwid
> +    urwid-readline
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "urwid-readline"
> +  ];
> +

```suggestion
  ];
  
  nativeCheckInputs = [
    pytestCheckHook <- if the package has tests
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];

```
