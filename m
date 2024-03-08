From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengv: init at 0-unstable-2020-08-06
Date: Fri, 08 Mar 2024 20:29:24 +0000
Message-ID: <293265.rc1518261088@nixpkgs.nixlore.dev>
In-Reply-To: <293265.patch.431a9ea23c90@nixpkgs.nixlore.dev>
References: <293265@nixpkgs.nixlore.dev> <293265.patch.431a9ea23c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293265#discussion_r1518261088
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengv/package.nix b/pkgs/by-name/op/opengv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "opengv";
> +  version = "master-2020-08-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "laurentkneip";
> +    repo = pname;

```suggestion
    repo = "opengv";
```
