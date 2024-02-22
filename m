From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqtdbustest: unstable-2017-01-06 -> 0.3.2; libqtdbusmock: unstable-2017-03-16 -> 0.9.1
Date: Thu, 22 Feb 2024 16:42:35 +0000
Message-ID: <290647.rc1499552238@nixpkgs.nixlore.dev>
In-Reply-To: <290647.patch.33aae84dddb5@nixpkgs.nixlore.dev>
References: <290647@nixpkgs.nixlore.dev> <290647.patch.33aae84dddb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290647#discussion_r1499552238
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqtdbusmock/default.nix b/pkgs/development/libraries/libqtdbusmock/default.nix
> @@ -17,19 +17,16 @@
> [...]
> -  src = fetchbzr {
> -    url = "lp:libqtdbusmock";
> -    rev = "49";
> -    sha256 = "sha256-q3jL8yGLgcNxXHPh9M9cTVtUvonrBUPNxuPJIvu7Q/s=";
> +  src = fetchFromGitLab {
> +    owner = "ubports";
> +    repo = "development/core/libqtdbusmock";
> +    rev = "0.9.1";

```suggestion
    rev = finalAttrs.version;
```
