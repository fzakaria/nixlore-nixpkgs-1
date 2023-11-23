From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 03:14:06 +0000
Message-ID: <269358.rc1402880779@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1402876614@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1402876614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1402880779
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-client/package.nix b/pkgs/by-name/li/linien-client/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "linien-client";
> +  version = "0.8.0";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {

~~maybe?~~

Forget this.
With pkgs/by-name, this would not work.
```
 .
└──  pkgs
    └──  by-name
        └──  li
            └──  linien
                ├──  client.nix
                ├──  common.nix
                ├──  gui.nix
                ├──  server.nix
                └──  test.nix
```
