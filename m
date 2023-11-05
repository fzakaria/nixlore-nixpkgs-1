From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-bamboo: init at 1.0.4
Date: Sun, 05 Nov 2023 05:55:09 +0000
Message-ID: <265085.rc1382512466@nixpkgs.nixlore.dev>
In-Reply-To: <265085.patch.e673ae140593@nixpkgs.nixlore.dev>
References: <265085@nixpkgs.nixlore.dev> <265085.patch.e673ae140593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265085#discussion_r1382512466
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fcitx5-bamboo";
> +  version = "1.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "fcitx5-bamboo";
> +    rev = version;

```suggestion
    rev = finalAttrs.version;
```
